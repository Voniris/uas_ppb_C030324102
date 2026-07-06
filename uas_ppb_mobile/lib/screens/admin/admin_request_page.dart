import 'package:flutter/material.dart';
import '../../models/design_request_model.dart';
import '../../services/design_request_service.dart';
import '../../theme/app_colors.dart';

const List<String> _statusOptions = ['Pending', 'In Review', 'In Progress', 'Completed'];

class AdminRequestsPage extends StatefulWidget {
  const AdminRequestsPage({super.key});

  @override
  State<AdminRequestsPage> createState() => _AdminRequestsPageState();
}

class _AdminRequestsPageState extends State<AdminRequestsPage> {
  List<DesignRequestModel> _requests = [];
  bool _isLoading = true;
  String? _errorText;
  String _filter = 'Semua';

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  Future<void> _loadRequests() async {
    setState(() {
      _isLoading = true;
      _errorText = null;
    });
    try {
      final data = await DesignRequestService.getAllRequests();
      if (!mounted) return;
      setState(() {
        _requests = data;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorText = 'Gagal memuat data: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _changeStatus(DesignRequestModel item, String newStatus) async {
    try {
      await DesignRequestService.updateStatus(item.id, newStatus);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Status "${item.serviceTypeName}" diubah ke $newStatus')),
      );
      _loadRequests();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal: $e'), backgroundColor: Colors.red));
    }
  }

  Future<void> _confirmDelete(DesignRequestModel item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Hapus Request?'),
        content: Text('Yakin ingin menghapus request "${item.serviceTypeName}" dari ${item.clientName ?? '-'}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await DesignRequestService.deleteRequest(item.id);
        _loadRequests();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal menghapus: $e'), backgroundColor: Colors.red));
      }
    }
  }

  void _showDetail(DesignRequestModel item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 24, right: 24, top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.serviceTypeName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                const SizedBox(height: 4),
                Text('${item.clientName ?? '-'} • ${item.companyName ?? '-'}', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 16),
                const Text('Project Description and Goals', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(item.projectDescription, style: const TextStyle(height: 1.4)),
                const SizedBox(height: 12),
                const Text('Target Audience', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(item.targetAudience?.isNotEmpty == true ? item.targetAudience! : '-'),
                const SizedBox(height: 12),
                const Text('Desired Features and Functionality', style: TextStyle(fontWeight: FontWeight.w600)),
                Text(item.desiredFeatures?.isNotEmpty == true ? item.desiredFeatures! : '-'),
                const SizedBox(height: 20),
                const Text('Ubah Status Pengerjaan', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _statusOptions.map((status) {
                    final isActive = item.status == status;
                    return ChoiceChip(
                      label: Text(status),
                      selected: isActive,
                      selectedColor: AppColors.statusColor(status).withAlpha(60),
                      onSelected: (_) {
                        Navigator.pop(context);
                        if (!isActive) _changeStatus(item, status);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
                    onPressed: () {
                      Navigator.pop(context);
                      _confirmDelete(item);
                    },
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Hapus Request Ini'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filter == 'Semua' ? _requests : _requests.where((r) => r.status == _filter).toList();

    final total = _requests.length;
    final pending = _requests.where((r) => r.status == 'Pending').length;
    final inProgress = _requests.where((r) => r.status == 'In Progress' || r.status == 'In Review').length;
    final completed = _requests.where((r) => r.status == 'Completed').length;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _loadRequests,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('WebCraft Admin Panel', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              const Text('Kelola semua request desain website dari client', style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 16),
              Row(
                children: [
                  _statCard('Total', total, AppColors.primaryDark),
                  const SizedBox(width: 10),
                  _statCard('Pending', pending, AppColors.statusPending),
                  const SizedBox(width: 10),
                  _statCard('Diproses', inProgress, AppColors.statusInProgress),
                  const SizedBox(width: 10),
                  _statCard('Selesai', completed, AppColors.statusCompleted),
                ],
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['Semua', ...(_statusOptions)].map((f) => _buildFilterChip(f)).toList(),
                ),
              ),
              const SizedBox(height: 16),
              if (_isLoading)
                const Padding(padding: EdgeInsets.symmetric(vertical: 40), child: Center(child: CircularProgressIndicator()))
              else if (_errorText != null)
                Column(
                  children: [
                    Text(_errorText!, style: const TextStyle(color: Colors.red), textAlign: TextAlign.center),
                    TextButton(onPressed: _loadRequests, child: const Text('Coba lagi')),
                  ],
                )
              else if (filtered.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: Text('Tidak ada request pada kategori ini.', style: TextStyle(color: Colors.grey))),
                )
              else
                ...filtered.map((item) => _buildRequestCard(item)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String label, int value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]),
        child: Column(
          children: [
            Text('$value', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _filter == label;
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryDark : Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF333333), fontWeight: FontWeight.w600, fontSize: 13)),
      ),
    );
  }

  Widget _buildRequestCard(DesignRequestModel item) {
    final statusColor = AppColors.statusColor(item.status);
    return GestureDetector(
      onTap: () => _showDetail(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(item.serviceTypeName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: statusColor.withAlpha(38), borderRadius: BorderRadius.circular(10)),
                  child: Text(item.status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 11)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text('${item.clientName ?? '-'} • ${item.companyName ?? '-'}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 4),
            Text(item.projectDescription, style: const TextStyle(fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/design_request_model.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/design_request_service.dart';
import '../theme/app_colors.dart';
import 'login_page.dart';

/// Halaman Profile client.
/// Bagian "Post" (foto-foto) pada mockup diganti menjadi daftar
/// "Status Pengerjaan" yang diambil langsung dari database (design_requests),
/// menampilkan apakah pesanan client sudah selesai, sedang dikerjakan,
/// masih direview, atau masih pending.
class ProfilePage extends StatefulWidget {
  final AppUser user;
  const ProfilePage({super.key, required this.user});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List<DesignRequestModel> _myRequests = [];
  bool _isLoading = true;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _loadMyRequests();
  }

  Future<void> _loadMyRequests() async {
    setState(() {
      _isLoading = true;
      _errorText = null;
    });
    try {
      final requests = await DesignRequestService.getMyRequests();
      if (!mounted) return;
      setState(() {
        _myRequests = requests;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorText = 'Gagal memuat status pengerjaan: $e';
        _isLoading = false;
      });
    }
  }

  void _showOrderTimeline(DesignRequestModel item) {
    final status = item.status;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.serviceTypeName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              const SizedBox(height: 4),
              Text(item.projectDescription, style: const TextStyle(fontSize: 13, color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 6),
              Text('Status Saat Ini: $status', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.statusColor(status))),
              const SizedBox(height: 20),
              _buildTimelineStep('1. Pesanan Diterima Studio', true, 'Pesanan masuk ke sistem database'),
              _buildTimelineStep('2. Review & Analisis UI/UX', status != 'Pending', 'Tim merancang wireframe & mockup figma'),
              _buildTimelineStep('3. Development & Coding API', status == 'In Progress' || status == 'Completed', 'Proses implementasi Laravel & Flutter'),
              _buildTimelineStep('4. Selesai & Serah Terima', status == 'Completed', 'Website siap digunakan!'),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryDark, foregroundColor: Colors.white),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup Timeline'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimelineStep(String step, bool isDone, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isDone ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isDone ? Colors.green : Colors.grey,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(step, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDone ? const Color(0xFF333333) : Colors.grey)),
                Text(desc, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: _loadMyRequests,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))]),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.primaryDark,
                      child: Text(
                        widget.user.firstName.isNotEmpty ? widget.user.firstName[0].toUpperCase() : '?',
                        style: const TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(widget.user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(
                      widget.user.companyName?.isNotEmpty == true
                          ? 'Client Studio • ${widget.user.companyName}'
                          : widget.user.email,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(widget.user.email, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Status Pengerjaan Pesanan Saya', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 12),
              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_errorText != null)
                Column(
                  children: [
                    Text(_errorText!, style: const TextStyle(color: Colors.red, fontSize: 13), textAlign: TextAlign.center),
                    TextButton(onPressed: _loadMyRequests, child: const Text('Coba lagi')),
                  ],
                )
              else if (_myRequests.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: const Column(
                    children: [
                      Icon(Icons.inbox_outlined, size: 40, color: Colors.grey),
                      SizedBox(height: 8),
                      Text('Belum ada pesanan desain website.', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                )
              else
                ..._myRequests.map((item) => _buildOrderStatusCard(item)),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]),
                child: Column(
                  children: [
                    _buildMenuOption(Icons.account_balance_wallet_outlined, 'Informasi Akun & Pembayaran', () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Metode Pembayaran'),
                          content: const Text('Pembayaran layanan WebCraft Studio dapat dilakukan melalui Transfer Bank BCA, Mandiri, atau menggunakan QRIS.'),
                          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
                        ),
                      );
                    }),
                    const Divider(height: 1),
                    _buildMenuOption(Icons.help_outline_rounded, 'Bantuan & WhatsApp Studio', () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Membuka koneksi ke WhatsApp Support Admin...')));
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _logout,
                  icon: const Icon(Icons.logout),
                  label: const Text('Log Out', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderStatusCard(DesignRequestModel item) {
    final statusColor = AppColors.statusColor(item.status);
    return GestureDetector(
      onTap: () => _showOrderTimeline(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.serviceTypeName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    item.projectDescription,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: statusColor.withAlpha(38), borderRadius: BorderRadius.circular(12)),
              child: Text(item.status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOption(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryDark),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}

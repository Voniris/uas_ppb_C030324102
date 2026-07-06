import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/design_request_service.dart';
import '../theme/app_colors.dart';
import 'profile_page.dart';

class MainNavigationScreen extends StatefulWidget {
  final AppUser user;
  const MainNavigationScreen({super.key, required this.user});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  void _switchToTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      DashboardPage(user: widget.user, onSelectService: () => _switchToTab(1)),
      RequestFormPage(user: widget.user),
      ProfilePage(user: widget.user),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.home_rounded),
            _buildNavItem(1, Icons.assignment_add),
            _buildNavItem(2, Icons.person_rounded),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _switchToTab(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent.withAlpha(70) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 28,
          color: isSelected ? AppColors.primaryDark : Colors.grey,
        ),
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  final AppUser user;
  final VoidCallback onSelectService;
  const DashboardPage({super.key, required this.user, required this.onSelectService});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _selectedFilter = 'Semua';
  final ScrollController _serviceScrollController = ScrollController();

  @override
  void dispose() {
    _serviceScrollController.dispose();
    super.dispose();
  }

  final List<Map<String, String>> _allPortfolios = [
    {
      'title': 'Web Toko Baju Olahraga',
      'category': 'E-Commerce',
      'price': 'Rp 4.500.000',
      'desc': 'Desain modern dengan fitur keranjang belanja & payment gateway otomatis.',
      'time': '3 Minggu Pengerjaan',
    },
    {
      'title': 'Sistem Informasi Cafe & Kasir',
      'category': 'Custom API',
      'price': 'Rp 5.000.000',
      'desc': 'Aplikasi manajemen stok barang, sistem kasir POS, dan laporan keuangan.',
      'time': '4 Minggu Pengerjaan',
    },
    {
      'title': 'Company Profile Tour Travel',
      'category': 'Landing Page',
      'price': 'Rp 2.000.000',
      'desc': 'Website satu halaman elegan dengan galeri foto wisata & tombol WhatsApp.',
      'time': '1 Minggu Pengerjaan',
    },
    {
      'title': 'Portal Berita & Artikel Kampus',
      'category': 'Custom API',
      'price': 'Rp 5.500.000',
      'desc': 'Sistem publikasi berita dengan manajemen penulis, komentar, dan kategori.',
      'time': '4 Minggu Pengerjaan',
    },
    {
      'title': 'Landing Page Produk Gadget',
      'category': 'Landing Page',
      'price': 'Rp 1.800.000',
      'desc': 'Fokus pada promosi produk tunggal dengan animasi scroll menarik.',
      'time': '5 Hari Pengerjaan',
    },
  ];

  void _showServiceDetail(BuildContext context, String title, String price, String fullDesc) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              const SizedBox(height: 8),
              Text(price, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF2E7D32))),
              const SizedBox(height: 16),
              Text(fullDesc, style: const TextStyle(fontSize: 14, color: Color(0xFF555555), height: 1.5)),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryDark,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    widget.onSelectService();
                  },
                  child: const Text('Pesan Layanan Ini Sekarang', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showPortfolioDetail(BuildContext context, Map<String, String> item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppColors.accent.withAlpha(90), borderRadius: BorderRadius.circular(8)),
                child: Text(item['category']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              ),
              const SizedBox(height: 12),
              Text(item['desc']!, style: const TextStyle(fontSize: 14, height: 1.4)),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.timer_outlined, size: 18, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text(item['time']!, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.monetization_on_outlined, size: 18, color: Color(0xFF2E7D32)),
                  const SizedBox(width: 6),
                  Text('Estimasi: ${item['price']!}', style: const TextStyle(fontSize: 13, color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.pop(context);
                widget.onSelectService();
              },
              child: const Text('Pesan Desain Seperti Ini'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredPortfolios = _selectedFilter == 'Semua'
        ? _allPortfolios
        : _allPortfolios.where((item) => item['category'] == _selectedFilter).toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.grid_view_rounded, size: 28, color: Color(0xFF333333)),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Menu Navigasi WebCraft Studio Aktif!'), duration: Duration(seconds: 1)),
                    );
                  },
                ),
                const Text(
                  'WebCraft Studio',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                ),
                CircleAvatar(
                  backgroundColor: AppColors.primaryDark,
                  child: Text(
                    widget.user.firstName.isNotEmpty ? widget.user.firstName[0].toUpperCase() : '?',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text('Halo, ${widget.user.firstName}! 👋', style: const TextStyle(fontSize: 15, color: Colors.grey)),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari paket desain web...',
                hintStyle: const TextStyle(color: Colors.black38),
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryDark),
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Paket Layanan Unggulan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
            const SizedBox(height: 12),
            SizedBox(
              height: 226,
              child: Listener(
                // Supaya bisa di-scroll pakai scroll wheel mouse (bukan cuma drag/sentuh).
                onPointerSignal: (event) {
                  if (event is PointerScrollEvent && _serviceScrollController.hasClients) {
                    final position = _serviceScrollController.position;
                    final delta = event.scrollDelta.dy != 0 ? event.scrollDelta.dy : event.scrollDelta.dx;
                    _serviceScrollController.jumpTo(
                      (_serviceScrollController.offset + delta).clamp(
                        position.minScrollExtent,
                        position.maxScrollExtent,
                      ),
                    );
                  }
                },
                child: ScrollConfiguration(
                  // Supaya bisa di-drag pakai mouse juga (default Flutter web cuma sentuh/trackpad).
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                      PointerDeviceKind.trackpad,
                      PointerDeviceKind.stylus,
                    },
                  ),
                  child: Scrollbar(
                    controller: _serviceScrollController,
                    thumbVisibility: true,
                    child: ListView(
                      controller: _serviceScrollController,
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.only(bottom: 16),
                      children: [
                        _buildServiceCard(
                          context,
                          'Landing Page / Profil',
                          'Rp 1.500.000',
                          'Cocok untuk company profile & promosi',
                          'Paket pembuatan website satu halaman yang sangat elegan dan responsive. Cocok untuk memperkenalkan profil perusahaan, promosi produk baru, atau portofolio pribadi dengan waktu pengerjaan yang super cepat.',
                          AppColors.primaryGradient,
                        ),
                        _buildServiceCard(
                          context,
                          'E-Commerce / Toko Online',
                          'Rp 4.500.000',
                          'Lengkap keranjang & payment gateway',
                          'Website toko online profesional dengan sistem katalog produk lengkap, keranjang belanja otomatis, integrasi ongkos kirim kurir lokal, serta payment gateway untuk menerima pembayaran via bank transfer, QRIS, dan e-wallet.',
                          AppColors.secondaryGradient,
                        ),
                        _buildServiceCard(
                          context,
                          'Custom Web Application',
                          'Rp 6.000.000',
                          'Sistem informasi atau kasir POS',
                          'Aplikasi web khusus sesuai spesifikasi rumit bisnis Anda. Mulai dari sistem informasi manajemen sekolah, kasir toko (POS), portal berita, hingga dashboard analis data dengan backend keamanan tingkat tinggi.',
                          const [AppColors.secondary, AppColors.primaryDeep],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('Semua'),
                  _buildFilterChip('Landing Page'),
                  _buildFilterChip('E-Commerce'),
                  _buildFilterChip('Custom API'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Portofolio Desain Web', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
            const SizedBox(height: 12),
            ...filteredPortfolios.map((item) => _buildPortfolioCard(context, item)),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context,
    String title,
    String price,
    String desc,
    String fullDesc,
    List<Color> gradientColors,
  ) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradientColors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(desc, style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.3)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: const TextStyle(color: AppColors.surface, fontSize: 16, fontWeight: FontWeight.bold)),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primaryDark,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                onPressed: () => _showServiceDetail(context, title, price, fullDesc),
                child: const Text('Pilih', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final bool isSelected = _selectedFilter == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = label;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryDark : Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: isSelected ? [const BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))] : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF333333),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPortfolioCard(BuildContext context, Map<String, String> item) {
    return GestureDetector(
      onTap: () => _showPortfolioDetail(context, item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 6),
                      Text(item['category']!, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Text(item['price']!, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RequestFormPage extends StatefulWidget {
  final AppUser user;
  const RequestFormPage({super.key, required this.user});

  @override
  State<RequestFormPage> createState() => _RequestFormPageState();
}

class _RequestFormPageState extends State<RequestFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _descController = TextEditingController();
  final _targetController = TextEditingController();
  final _featuresController = TextEditingController();

  List<ServiceOption> _serviceOptions = [];
  int? _selectedServiceId;
  bool _isLoadingOptions = true;
  bool _isSubmitting = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _loadServiceTypes();
  }

  Future<void> _loadServiceTypes() async {
    setState(() {
      _isLoadingOptions = true;
      _loadError = null;
    });
    try {
      final options = await DesignRequestService.getServiceTypes();
      if (!mounted) return;
      setState(() {
        _serviceOptions = options;
        _selectedServiceId = options.isNotEmpty ? options.first.id : null;
        _isLoadingOptions = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = 'Gagal memuat daftar layanan: $e';
        _isLoadingOptions = false;
      });
    }
  }

  Future<void> submitForm() async {
    if (!_formKey.currentState!.validate() || _selectedServiceId == null) return;
    setState(() => _isSubmitting = true);

    try {
      await DesignRequestService.submitRequest(
        serviceTypeId: _selectedServiceId!,
        projectDescription: _descController.text,
        targetAudience: _targetController.text,
        desiredFeatures: _featuresController.text,
      );

      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 28),
                SizedBox(width: 10),
                Text('Request Berhasil!'),
              ],
            ),
            content: const Text('Pesanan desain website Anda telah berhasil disimpan ke database dan sedang menunggu konfirmasi admin studio.'),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Mantap!'),
              ),
            ],
          ),
        );
        _formKey.currentState!.reset();
        _descController.clear();
        _targetController.clear();
        _featuresController.clear();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _descController.dispose();
    _targetController.dispose();
    _featuresController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text('Request Desain Website', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
              ),
              const SizedBox(height: 4),
              const Center(
                child: Text(
                  'Data client di bawah otomatis terisi dari akun kamu yang sedang login.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
              const Text('Client Name', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: widget.user.firstName,
                      readOnly: true,
                      style: TextStyle(color: Colors.grey.shade700),
                      decoration: InputDecoration(hintText: 'First', fillColor: Colors.grey.shade200),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      initialValue: widget.user.lastName ?? '',
                      readOnly: true,
                      style: TextStyle(color: Colors.grey.shade700),
                      decoration: InputDecoration(hintText: 'Last', fillColor: Colors.grey.shade200),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Company Name', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                initialValue: widget.user.companyName ?? '',
                readOnly: true,
                style: TextStyle(color: Colors.grey.shade700),
                decoration: InputDecoration(hintText: '-', fillColor: Colors.grey.shade200),
              ),
              const SizedBox(height: 16),
              const Text('Email Address', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                initialValue: widget.user.email,
                readOnly: true,
                style: TextStyle(color: Colors.grey.shade700),
                decoration: InputDecoration(hintText: '-', fillColor: Colors.grey.shade200),
              ),
              const SizedBox(height: 20),
              const Text('Pilih Paket Layanan', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              if (_isLoadingOptions)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_loadError != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_loadError!, style: const TextStyle(color: Colors.red, fontSize: 13)),
                    TextButton(onPressed: _loadServiceTypes, child: const Text('Coba lagi')),
                  ],
                )
              else
                DropdownButtonFormField<int>(
                  initialValue: _selectedServiceId,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.layers_outlined, color: AppColors.primaryDark),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                  items: _serviceOptions
                      .map((option) => DropdownMenuItem(value: option.id, child: Text(option.name)))
                      .toList(),
                  onChanged: (value) => setState(() => _selectedServiceId = value),
                ),
              const SizedBox(height: 16),
              const Text('Project Description and Goals', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: const InputDecoration(hintText: 'Jelaskan visi dan tujuan website yang ingin Anda buat...', hintStyle: TextStyle(color: Colors.black38)),
                validator: (val) => val!.isEmpty ? 'Deskripsi harus diisi' : null,
              ),
              const SizedBox(height: 16),
              const Text('Target Audience', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _targetController,
                decoration: const InputDecoration(hintText: 'Contoh: Anak muda umur 18-25 tahun...', hintStyle: TextStyle(color: Colors.black38), prefixIcon: Icon(Icons.groups_outlined, color: AppColors.primaryDark)),
              ),
              const SizedBox(height: 16),
              const Text('Desired Features and Functionality', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _featuresController,
                maxLines: 3,
                decoration: const InputDecoration(hintText: 'Fitur yang diinginkan: Keranjang belanja, Chat WhatsApp, dll...', hintStyle: TextStyle(color: Colors.black38)),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryDark,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: (_isSubmitting || _selectedServiceId == null) ? null : submitForm,
                  child: _isSubmitting
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Submit Request', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

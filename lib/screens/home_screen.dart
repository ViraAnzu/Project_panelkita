import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'input_step1_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedNavIndex = 0;

  // View pages untuk bottom navigation
  late final List<Widget> _pages = [
    _buildBerandaView(),
    const HistoryScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(index: _selectedNavIndex, children: _pages),
      floatingActionButton: _selectedNavIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const InputStep1Screen()),
                );
              },
              backgroundColor: AppColors.accent,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              label: const Row(
                children: [
                  Icon(Icons.add, size: 16),
                  SizedBox(width: 5),
                  Text(
                    'Tambah Data',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.borderLight, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: AppColors.surface,
          elevation: 0,
          currentIndex: _selectedNavIndex,
          onTap: (index) {
            setState(() {
              _selectedNavIndex = index;
            });
          },
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.text4,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'Riwayat',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }

  // ===== BERANDA VIEW =====
  Widget _buildBerandaView() {
    return CustomScrollView(
      slivers: [
        // ===== HEADER BIRU =====
        SliverAppBar(
          pinned: true,
          expandedHeight: 72,
          backgroundColor: AppColors.primary,
          elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            background: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Greeting + Nama
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Selamat pagi,',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Budi Santoso',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  // Notif + Avatar
                  Row(
                    children: [
                      // Notification Bell
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.notifications_none,
                              color: Colors.white,
                            ),
                            onPressed: () {},
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.primary,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Avatar
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.25),
                            width: 2,
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            'BS',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        // ===== MAIN CONTENT =====
        SliverToBoxAdapter(
          child: Column(
            children: [
              // Points Card (overlap ke atas header)
              Transform.translate(
                offset: const Offset(0, -12),
                child: _buildPointsCard(),
              ),

              const SizedBox(height: 10),

              // Mission Card
              _buildMissionCard(),

              const SizedBox(height: 10),

              // Riwayat Section
              _buildHistorySection(),

              const SizedBox(height: 80), // Spacing untuk FAB & Bottom Nav
            ],
          ),
        ),
      ],
    );
  }

  // ===== WIDGET: POINTS CARD =====
  Widget _buildPointsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Poin + Tukarkan Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Poin Terkumpul',
                    style: TextStyle(fontSize: 11, color: AppColors.text3),
                  ),
                  const SizedBox(height: 1),
                  const Text(
                    '4.500',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      height: 1.0,
                    ),
                  ),
                  const Text(
                    'poin',
                    style: TextStyle(fontSize: 11, color: AppColors.text4),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Tukarkan',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Progress Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '4.500 / 5.000',
                style: TextStyle(fontSize: 10, color: AppColors.text4),
              ),
              const Text(
                '500 lagi → Rp 50.000',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: 0.9,
              minHeight: 6,
              backgroundColor: AppColors.borderLight,
              valueColor: AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  // ===== WIDGET: MISSION CARD =====
  Widget _buildMissionCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueTintBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.blueTintBorder, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            margin: const EdgeInsets.only(right: 8, top: 1),
            child: const Icon(
              Icons.my_location,
              size: 18,
              color: AppColors.primary,
            ),
          ),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Misi Mingguan',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 1),
                const Text(
                  'Input 5 struk belanja minggu ini',
                  style: TextStyle(fontSize: 11, color: Color(0xFF3B5FBF)),
                ),
                const SizedBox(height: 8),

                // Dot Progress
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        // 3 dots done
                        ...[0, 1, 2].map((i) {
                          return Container(
                            width: 13,
                            height: 13,
                            margin: EdgeInsets.only(right: i < 2 ? 3 : 0),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.check,
                                size: 8,
                                color: Colors.white,
                              ),
                            ),
                          );
                        }),
                        const SizedBox(width: 3),
                        // 2 dots pending
                        ...[0, 1].map((i) {
                          return Container(
                            width: 13,
                            height: 13,
                            margin: EdgeInsets.only(right: i < 1 ? 3 : 0),
                            decoration: const BoxDecoration(
                              color: AppColors.blueTintBorder,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ],
                    ),
                    const Text(
                      '3 / 5',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Progress Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: 0.6,
                    minHeight: 4,
                    backgroundColor: AppColors.blueTintBorder,
                    valueColor: AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===== WIDGET: HISTORY SECTION =====
  Widget _buildHistorySection() {
    final historyItems = [
      {
        'store': 'Indomaret',
        'date': '12 Mar',
        'products': '5 produk',
        'amount': 'Rp 85.000',
        'status': 'Terverifikasi',
        'statusType': 'success',
        'icon': Icons.storefront,
        'iconColor': Colors.green,
        'iconBg': const Color(0xFFF0FDF4),
      },
      {
        'store': 'Alfamart',
        'date': '10 Mar',
        'products': '3 produk',
        'amount': 'Rp 120.000',
        'status': 'Diproses',
        'statusType': 'warning',
        'icon': Icons.store,
        'iconColor': Colors.orange,
        'iconBg': const Color(0xFFFFFBEB),
      },
      {
        'store': 'Superindo',
        'date': '8 Mar',
        'products': '12 produk',
        'amount': 'Rp 250.000',
        'status': 'Terverifikasi',
        'statusType': 'success',
        'icon': Icons.storefront,
        'iconColor': Colors.green,
        'iconBg': const Color(0xFFF0FDF4),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Riwayat Belanja',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text1,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() => _selectedNavIndex = 1);
                },
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // History Items
        ...historyItems.asMap().entries.map((entry) {
          int idx = entry.key;
          Map item = entry.value;

          return Container(
            margin: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: idx < historyItems.length - 1 ? 5 : 5,
            ),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.borderLight, width: 0.5),
            ),
            child: Row(
              children: [
                // Icon Container
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: item['iconBg'],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Icon(
                      item['icon'],
                      size: 17,
                      color: item['iconColor'],
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Info Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['store'],
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text1,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        '${item['date']} · ${item['products']}',
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.text4,
                        ),
                      ),
                    ],
                  ),
                ),

                // Right Info
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item['amount'],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: item['statusType'] == 'success'
                            ? const Color(0xFFDCFCE7)
                            : const Color(0xFFFEF9C3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item['statusType'] == 'success'
                                ? Icons.check_circle
                                : Icons.schedule,
                            size: 10,
                            color: item['statusType'] == 'success'
                                ? const Color(0xFF166534)
                                : const Color(0xFF92400E),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            item['status'],
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: item['statusType'] == 'success'
                                  ? const Color(0xFF166534)
                                  : const Color(0xFF92400E),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

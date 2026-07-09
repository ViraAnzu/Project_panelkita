import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../services/notification_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ===== HEADER =====
          SliverAppBar(
            pinned: true,
            expandedHeight: 60,
            backgroundColor: AppColors.primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Profil Saya',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Kelola informasi akun panelis Anda',
                      style: TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ===== CONTENT =====
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ===== PROFILE CARD =====
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.borderLight,
                        width: 0.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Avatar + Info
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.accent.withOpacity(0.3),
                                  width: 3,
                                ),
                              ),
                              child: const Center(
                                child: Text(
                                  'BS',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Budi Santoso',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.text1,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  const Text(
                                    'budi.santoso@email.com',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: AppColors.text4,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEFF6FF),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text(
                                      'Member Aktif',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Container(height: 0.5, color: AppColors.borderLight),
                        const SizedBox(height: 14),

                        // Stats
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildStatItem(
                              title: 'Total Poin',
                              value: '4.500',
                              icon: Icons.star,
                            ),
                            Container(width: 0.5, color: AppColors.borderLight),
                            _buildStatItem(
                              title: 'Data Terkirim',
                              value: '12',
                              icon: Icons.check_circle,
                            ),
                            Container(width: 0.5, color: AppColors.borderLight),
                            _buildStatItem(
                              title: 'Level',
                              value: 'Silver',
                              icon: Icons.shield,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ===== MENU ITEMS =====
                  _buildMenuSection(
                    title: 'Akun',
                    items: [
                      {
                        'icon': Icons.person_outline,
                        'label': 'Edit Profil',
                        'onTap': () => _showNotImplemented(),
                      },
                      {
                        'icon': Icons.lock_outline,
                        'label': 'Ubah Kata Sandi',
                        'onTap': () => _showNotImplemented(),
                      },
                      {
                        'icon': Icons.notifications_outlined,
                        'label': 'Notifikasi',
                        'onTap': _showNotImplemented,
                      },
                      {
                        'icon': Icons.send,
                        'label': 'Kirim Notifikasi',
                        'onTap': _sendTestNotification,
                      },
                    ],
                  ),
                  const SizedBox(height: 12),

                  _buildMenuSection(
                    title: 'Bantuan & Dukungan',
                    items: [
                      {
                        'icon': Icons.help_outline,
                        'label': 'Pertanyaan Umum',
                        'onTap': () => _showNotImplemented(),
                      },
                      {
                        'icon': Icons.chat_bubble_outline,
                        'label': 'Hubungi Support',
                        'onTap': () => _showNotImplemented(),
                      },
                      {
                        'icon': Icons.info_outline,
                        'label': 'Tentang PanelKita',
                        'onTap': () => _showNotImplemented(),
                      },
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ===== LOGOUT BUTTON =====
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Keluar?'),
                            content: const Text(
                              'Apakah Anda yakin ingin keluar dari akun?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Batal'),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    '/',
                                    (route) => false,
                                  );
                                },
                                child: const Text(
                                  'Keluar',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppColors.error,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Keluar dari Akun',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 18),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.text1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(fontSize: 10, color: AppColors.text4),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection({
    required String title,
    required List<Map<String, dynamic>> items,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderLight, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.text3,
                letterSpacing: 0.5,
              ),
            ),
          ),
          ...items.asMap().entries.map((entry) {
            int idx = entry.key;
            Map item = entry.value;
            bool isLast = idx == items.length - 1;

            return Column(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 0,
                  ),
                  leading: Icon(item['icon'], size: 18, color: AppColors.text3),
                  title: Text(
                    item['label'],
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.text2,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: AppColors.text4,
                  ),
                  onTap: item['onTap'],
                  minVerticalPadding: 0,
                ),
                if (!isLast)
                  Container(
                    height: 0.5,
                    color: AppColors.borderLight,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Future<void> _sendTestNotification() async {
    await NotificationService().showNotification(
      id: 1,
      title: 'PanelKita Notification',
      body: 'Ini adalah notifikasi demo dari aplikasi PanelKita.',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notifikasi dikirim. Cek perangkat Anda.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showNotImplemented() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fitur ini belum tersedia'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final historyItems = [
      {
        'store': 'Indomaret',
        'date': '12 Mar',
        'products': '5 produk',
        'amount': 'Rp 85.000',
        'points': '+425 poin',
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
        'points': '+120 poin',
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
        'points': '+550 poin',
        'status': 'Terverifikasi',
        'statusType': 'success',
        'icon': Icons.storefront,
        'iconColor': Colors.green,
        'iconBg': const Color(0xFFF0FDF4),
      },
      {
        'store': 'Carrefour',
        'date': '5 Mar',
        'products': '8 produk',
        'amount': 'Rp 180.000',
        'points': '+300 poin',
        'status': 'Terverifikasi',
        'statusType': 'success',
        'icon': Icons.storefront,
        'iconColor': Colors.green,
        'iconBg': const Color(0xFFF0FDF4),
      },
    ];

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
                      'Riwayat Belanja',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Lihat semua transaksi pembelian Anda',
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
                  // Filter Tabs (optional)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('Semua', true),
                        const SizedBox(width: 8),
                        _buildFilterChip('Terverifikasi', false),
                        const SizedBox(width: 8),
                        _buildFilterChip('Diproses', false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // History Items
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: historyItems.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = historyItems[index];
                      return _buildHistoryItem(item);
                    },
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

  Widget _buildFilterChip(String label, bool isActive) {
    return FilterChip(
      label: Text(label),
      selected: isActive,
      onSelected: (_) {},
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.accent.withOpacity(0.2),
      labelStyle: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: isActive ? AppColors.accent : AppColors.text3,
      ),
      side: BorderSide(
        color: isActive ? AppColors.accent : AppColors.borderLight,
        width: 1.5,
      ),
    );
  }

  Widget _buildHistoryItem(Map item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderLight, width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Icon Container
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: item['iconBg'],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Icon(item['icon'], size: 20, color: item['iconColor']),
                ),
              ),
              const SizedBox(width: 12),

              // Info Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['store'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${item['date']} · ${item['products']}',
                      style: const TextStyle(
                        fontSize: 11,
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
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: item['statusType'] == 'success'
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFFEF9C3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item['status'],
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: item['statusType'] == 'success'
                            ? const Color(0xFF166534)
                            : const Color(0xFF92400E),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(height: 0.5, color: AppColors.borderLight),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Poin diterima:',
                style: TextStyle(fontSize: 11, color: AppColors.text3),
              ),
              Text(
                item['points'],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

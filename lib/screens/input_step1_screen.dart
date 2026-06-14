import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_text_field.dart';
import 'input_step2_screen.dart';

class InputStep1Screen extends StatefulWidget {
  const InputStep1Screen({super.key});

  @override
  State<InputStep1Screen> createState() => _InputStep1ScreenState();
}

class _InputStep1ScreenState extends State<InputStep1Screen> {
  int _selectedStoreType = 0; // 0=minimarket, 1=supermarket, 2=warung, 3=online
  final TextEditingController _storeNameController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  @override
  void dispose() {
    _storeNameController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ===== MAIN CONTENT =====
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 80),
            child: Column(
              children: [
                // ===== NAVIGATION HEADER =====
                Container(
                  color: AppColors.surface,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      // Top row: Back + Title + Step label
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Icon(
                              Icons.arrow_back,
                              color: AppColors.text2,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              'Input Pembelian Baru',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text1,
                              ),
                            ),
                          ),
                          const Text(
                            'Langkah 1 / 3',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text3,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Step dots indicator
                      Row(
                        children: [
                          _buildStepDot(1, isActive: true),
                          const SizedBox(width: 4),
                          _buildStepDot(2, isActive: false),
                          const SizedBox(width: 4),
                          _buildStepDot(3, isActive: false),
                          const SizedBox(width: 4),
                          const Text(
                            'Toko & Waktu',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.text4,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(height: 0.5, color: AppColors.borderLight),

                // ===== FORM CONTENT =====
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Di mana Anda berbelanja?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text1,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ===== STORE TYPE SELECTION GRID =====
                      const Text(
                        'JENIS TOKO',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text3,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Grid 2x2
                      GridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: 6,
                        crossAxisSpacing: 6,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildStoreTypeCard(
                            index: 0,
                            icon: Icons.storefront_outlined,
                            label: 'Minimarket',
                          ),
                          _buildStoreTypeCard(
                            index: 1,
                            icon: Icons.business_outlined,
                            label: 'Supermarket',
                          ),
                          _buildStoreTypeCard(
                            index: 2,
                            icon: Icons.home_outlined,
                            label: 'Warung / Toko',
                          ),
                          _buildStoreTypeCard(
                            index: 3,
                            icon: Icons.shopping_bag_outlined,
                            label: 'Online',
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // ===== NAMA TOKO FIELD =====
                      CustomTextField(
                        label: 'NAMA TOKO (OPSIONAL)',
                        hintText: 'Cth: Indomaret Depok',
                        prefixIcon: Icons.location_on_outlined,
                        controller: _storeNameController,
                      ),
                      const SizedBox(height: 12),

                      // ===== TANGGAL PEMBELIAN FIELD =====
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'TANGGAL PEMBELIAN',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text3,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          GestureDetector(
                            onTap: () => _selectDate(context),
                            child: Container(
                              height: 46,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppColors.border,
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today_outlined,
                                    size: 18,
                                    color: AppColors.text4,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _dateController.text.isEmpty
                                          ? 'Pilih tanggal'
                                          : _dateController.text,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: _dateController.text.isEmpty
                                            ? AppColors.text4
                                            : AppColors.text1,
                                      ),
                                    ),
                                  ),
                                  const Icon(
                                    Icons.expand_more,
                                    size: 18,
                                    color: AppColors.text4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ===== ACTION BAR BUTTON =====
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.borderLight, width: 0.5),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi: tanggal harus dipilih
                    if (_dateController.text.isEmpty) {
                      _showValidationDialog(
                        context,
                        'Tanggal Diperlukan',
                        'Silakan pilih tanggal pembelian untuk melanjutkan',
                      );
                      return;
                    }

                    // Navigasi ke Step 2
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => InputStep2Screen(
                          storeType: [
                            'Minimarket',
                            'Supermarket',
                            'Warung',
                            'Online',
                          ][_selectedStoreType],
                          storeName: _storeNameController.text.isEmpty
                              ? 'Toko ${['Minimarket', 'Supermarket', 'Warung', 'Online'][_selectedStoreType]}'
                              : _storeNameController.text,
                          purchaseDate: _dateController.text,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Lanjutkan →',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== HELPER WIDGETS =====
  Widget _buildStepDot(int step, {required bool isActive}) {
    return Container(
      width: isActive ? 24 : 8,
      height: 6,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.border,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  Widget _buildStoreTypeCard({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = _selectedStoreType == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedStoreType = index;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blueTintBg : AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.borderLight,
            width: isSelected ? 2 : 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? AppColors.primary : AppColors.text4,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? AppColors.primary : AppColors.text3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: AppColors.surface,
              onSurface: AppColors.text1,
            ),
          ),
          child: child ?? const SizedBox(),
        );
      },
    );

    if (picked != null) {
      final List<String> dayNames = [
        'Minggu',
        'Senin',
        'Selasa',
        'Rabu',
        'Kamis',
        'Jumat',
        'Sabtu',
      ];
      final List<String> monthNames = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'Mei',
        'Jun',
        'Jul',
        'Agu',
        'Sep',
        'Okt',
        'Nov',
        'Des',
      ];

      final formattedDate =
          '${dayNames[picked.weekday % 7]}, ${picked.day} ${monthNames[picked.month - 1]} ${picked.year}';

      setState(() {
        _dateController.text = formattedDate;
      });
    }
  }

  void _showValidationDialog(
    BuildContext context,
    String title,
    String message,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        icon: Container(
          width: 56,
          height: 56,
          decoration: const BoxDecoration(
            color: Color(0xFFFFEDD5),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.info_outline,
            color: Color(0xFFD97706),
            size: 28,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, color: AppColors.text3),
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: const Text(
                'OK',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'input_step3_screen.dart';

class InputStep2Screen extends StatefulWidget {
  final String storeType;
  final String storeName;
  final String purchaseDate;

  const InputStep2Screen({
    super.key,
    required this.storeType,
    required this.storeName,
    required this.purchaseDate,
  });

  @override
  State<InputStep2Screen> createState() => _InputStep2ScreenState();
}

class _InputStep2ScreenState extends State<InputStep2Screen> {
  final TextEditingController _totalController = TextEditingController();
  int _estimatedPoints = 0;

  @override
  void dispose() {
    _totalController.dispose();
    super.dispose();
  }

  void _updateEstimatedPoints(String value) {
    setState(() {
      if (value.isEmpty) {
        _estimatedPoints = 0;
      } else {
        try {
          final amount = int.parse(value.replaceAll(RegExp(r'[^0-9]'), ''));
          _estimatedPoints = amount ~/ 1000; // 1 poin per 1000 rupiah
        } catch (e) {
          _estimatedPoints = 0;
        }
      }
    });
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
                            'Langkah 2 / 3',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text3,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Step dots (dot 1 done, dot 2 active, dot 3 inactive)
                      Row(
                        children: [
                          _buildStepDot(1, isDone: true),
                          const SizedBox(width: 4),
                          _buildStepDot(2, isDone: false, isActive: true),
                          const SizedBox(width: 4),
                          _buildStepDot(3, isDone: false),
                          const SizedBox(width: 4),
                          const Text(
                            'Foto & Nilai',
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
                        'Foto struk & nilai belanja',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text1,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ===== UPLOAD AREA =====
                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Fitur kamera belum tersedia di demo',
                              ),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.text4,
                              width: 2,
                              strokeAlign: BorderSide.strokeAlignCenter,
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.camera_alt_outlined,
                                  color: AppColors.accent,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Foto Struk Belanja',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.text1,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Ketuk untuk kamera atau pilih dari galeri',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.text4,
                                ),
                              ),
                              const SizedBox(height: 10),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.surface,
                                  foregroundColor: AppColors.accent,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  side: const BorderSide(
                                    color: AppColors.accent,
                                    width: 1.5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Ambil Foto',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ===== TIP BOX =====
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFBEB),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFFDE68A),
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.lightbulb_outline,
                              color: Color(0xFFD97706),
                              size: 15,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: const Text(
                                'Foto jelas = verifikasi lebih cepat & poin diberikan lebih awal.',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF92400E),
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ===== TOTAL BELANJA FIELD =====
                      const Text(
                        'TOTAL NILAI BELANJA',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text3,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          // Prefix "Rp"
                          Container(
                            width: 50,
                            height: 46,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F9FF),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10),
                              ),
                              border: Border(
                                left: BorderSide(
                                  color: AppColors.accent,
                                  width: 2,
                                ),
                                top: BorderSide(
                                  color: AppColors.accent,
                                  width: 2,
                                ),
                                bottom: BorderSide(
                                  color: AppColors.accent,
                                  width: 2,
                                ),
                                right: BorderSide(
                                  color: const Color(0xFFBAE6FD),
                                  width: 1.5,
                                ),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                'Rp',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accent,
                                ),
                              ),
                            ),
                          ),

                          // Input field
                          Expanded(
                            child: Container(
                              height: 46,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(10),
                                  bottomRight: Radius.circular(10),
                                ),
                                border: Border(
                                  right: BorderSide(
                                    color: AppColors.accent,
                                    width: 2,
                                  ),
                                  top: BorderSide(
                                    color: AppColors.accent,
                                    width: 2,
                                  ),
                                  bottom: BorderSide(
                                    color: AppColors.accent,
                                    width: 2,
                                  ),
                                ),
                              ),
                              child: TextField(
                                controller: _totalController,
                                keyboardType: TextInputType.number,
                                onChanged: _updateEstimatedPoints,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.text1,
                                ),
                                decoration: const InputDecoration(
                                  hintText: '85.000',
                                  hintStyle: TextStyle(color: AppColors.text4),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // ===== POINTS PREVIEW CARD =====
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFBBF7D0),
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Estimasi poin dari struk',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF166534),
                              ),
                            ),
                            Text(
                              '+$_estimatedPoints poin',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF16A34A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ===== ACTION BAR (2 BUTTONS) =====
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
              child: Row(
                children: [
                  // Tombol Kembali
                  SizedBox(
                    width: 100,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: AppColors.borderLight,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        '← Kembali',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.text3,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Tombol Lanjutkan
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Validasi: total belanja harus diisi
                          if (_totalController.text.isEmpty) {
                            _showValidationDialog(
                              context,
                              'Total Belanja Diperlukan',
                              'Silakan masukkan total nilai belanja Anda',
                            );
                            return;
                          }

                          // Validasi: jumlah harus valid
                          try {
                            final amount = int.parse(
                              _totalController.text.replaceAll(
                                RegExp(r'[^0-9]'),
                                '',
                              ),
                            );
                            if (amount == 0) {
                              _showValidationDialog(
                                context,
                                'Jumlah Tidak Valid',
                                'Total belanja harus lebih dari 0',
                              );
                              return;
                            }
                          } catch (e) {
                            _showValidationDialog(
                              context,
                              'Format Tidak Valid',
                              'Silakan masukkan jumlah dalam format angka',
                            );
                            return;
                          }

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => InputStep3Screen(
                                storeType: widget.storeType,
                                storeName: widget.storeName,
                                purchaseDate: widget.purchaseDate,
                                totalAmount: _totalController.text,
                                estimatedPoints: _estimatedPoints,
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepDot(int step, {bool isDone = false, bool isActive = false}) {
    return Container(
      width: isActive ? 24 : 8,
      height: 6,
      decoration: BoxDecoration(
        color: isDone || isActive ? AppColors.primary : AppColors.border,
        borderRadius: BorderRadius.circular(3),
      ),
    );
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

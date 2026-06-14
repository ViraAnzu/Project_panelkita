import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class InputStep3Screen extends StatefulWidget {
  final String storeType;
  final String storeName;
  final String purchaseDate;
  final String totalAmount;
  final int estimatedPoints;

  const InputStep3Screen({
    super.key,
    required this.storeType,
    required this.storeName,
    required this.purchaseDate,
    required this.totalAmount,
    required this.estimatedPoints,
  });

  @override
  State<InputStep3Screen> createState() => _InputStep3ScreenState();
}

class _InputStep3ScreenState extends State<InputStep3Screen> {
  List<Map<String, String>> products = [
    {
      'name': 'Indomie Goreng 85g',
      'category': 'Mie Instan',
      'quantity': '3 × Rp 3.000',
    },
  ];

  final int pointsPerProduct = 30;

  int getTotalProductPoints() {
    return products.length * pointsPerProduct;
  }

  int getTotalPoints() {
    return widget.estimatedPoints + getTotalProductPoints();
  }

  void _addProduct() {
    setState(() {
      products.add({'name': '', 'category': '', 'quantity': ''});
    });
  }

  void _removeProduct(int index) {
    setState(() {
      products.removeAt(index);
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
                            'Langkah 3 / 3',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text3,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Step dots (semua active/done)
                      Row(
                        children: [
                          _buildStepDot(1, isDone: true),
                          const SizedBox(width: 4),
                          _buildStepDot(2, isDone: true),
                          const SizedBox(width: 4),
                          _buildStepDot(3, isActive: true),
                          const SizedBox(width: 4),
                          const Text(
                            'Detail Produk',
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
                        'Detail Produk yang Dibeli',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Min. 1 produk untuk mendapatkan poin tambahan (+30 poin/produk)',
                        style: TextStyle(fontSize: 11, color: AppColors.text3),
                      ),
                      const SizedBox(height: 12),

                      // ===== PRODUCT CARDS =====
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 0),
                        itemBuilder: (context, index) {
                          return _buildProductCard(index);
                        },
                      ),
                      const SizedBox(height: 8),

                      // ===== TOMBOL TAMBAH PRODUK =====
                      GestureDetector(
                        onTap: _addProduct,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppColors.border,
                              width: 1.5,
                              strokeAlign: BorderSide.strokeAlignCenter,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(
                                Icons.add,
                                color: AppColors.accent,
                                size: 15,
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Tambah Produk Lain',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ===== POINTS SUMMARY CARD =====
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.blueTintBg,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.blueTintBorder,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Ringkasan Poin',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Poin dari struk',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: AppColors.text3,
                                  ),
                                ),
                                Text(
                                  '+${widget.estimatedPoints}',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: AppColors.text3,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Poin dari detail produk',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: AppColors.text3,
                                  ),
                                ),
                                Text(
                                  '+${getTotalProductPoints()}',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.success,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 0.5,
                              color: AppColors.blueTintBorder,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total Poin',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text(
                                  '+${getTotalPoints()} poin',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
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
              ],
            ),
          ),

          // ===== ACTION BAR (KIRIM DATA) =====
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
                  // Tombol Kirim Data (HIJAU)
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Validasi: minimal 1 produk
                          if (products.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Tambahkan minimal 1 produk'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                            return;
                          }

                          // SUCCESS DIALOG
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              icon: Container(
                                width: 56,
                                height: 56,
                                decoration: const BoxDecoration(
                                  color: AppColors.success,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                              title: const Text(
                                'Data Berhasil Dikirim!',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              content: Text(
                                '+${getTotalPoints()} poin ditambahkan ke akun Anda.',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.text3,
                                ),
                              ),
                              actions: [
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.popUntil(
                                        context,
                                        (route) => route.isFirst,
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      'Kembali ke Beranda',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981), // Hijau
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          '✓ Kirim Data Pembelian',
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

  Widget _buildProductCard(int index) {
    final product = products[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderLight, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Produk X + delete button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Produk ${index + 1}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text1,
                ),
              ),
              if (products.length > 1)
                GestureDetector(
                  onTap: () => _removeProduct(index),
                  child: const Icon(
                    Icons.close,
                    color: AppColors.text4,
                    size: 14,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),

          // Product name field (EDITABLE)
          const Text(
            'NAMA / SCAN BARCODE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppColors.text3,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            decoration: InputDecoration(
              hintText: 'Contoh: Indomie Goreng 85g',
              hintStyle: const TextStyle(color: AppColors.text4),
              prefixIcon: const Icon(
                Icons.barcode_reader,
                color: AppColors.accent,
                size: 16,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: AppColors.border,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: AppColors.accent,
                  width: 1.5,
                ),
              ),
              isDense: true,
            ),
            style: const TextStyle(fontSize: 11, color: AppColors.text1),
            onChanged: (value) {
              setState(() {
                products[index]['name'] = value;
              });
            },
            controller: TextEditingController(text: product['name']),
          ),
          const SizedBox(height: 8),

          // Category & Qty grid (EDITABLE)
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'KATEGORI',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text3,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Cth: Mie Instan',
                        hintStyle: const TextStyle(color: AppColors.text4),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppColors.border,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppColors.accent,
                            width: 1.5,
                          ),
                        ),
                        isDense: true,
                      ),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.text1,
                      ),
                      onChanged: (value) {
                        setState(() {
                          products[index]['category'] = value;
                        });
                      },
                      controller: TextEditingController(
                        text: product['category'],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'QTY × HARGA',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text3,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      decoration: InputDecoration(
                        hintText: '3 × Rp 3.000',
                        hintStyle: const TextStyle(color: AppColors.text4),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 8,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppColors.border,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppColors.accent,
                            width: 1.5,
                          ),
                        ),
                        isDense: true,
                      ),
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.text1,
                      ),
                      onChanged: (value) {
                        setState(() {
                          products[index]['quantity'] = value;
                        });
                      },
                      controller: TextEditingController(
                        text: product['quantity'],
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
}

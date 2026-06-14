import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Input field custom dengan label di atas dan border bulat,
/// sesuai desain Figma PanelKita.
///
/// Dipakai di Login (email, password) dan nantinya
/// di form Input Pembelian (nama toko, tanggal, dll).
class CustomTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final bool obscureText;
  final Color borderColor;
  final double borderWidth;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.obscureText = false,
    this.borderColor = AppColors.border,
    this.borderWidth = 1.5,
    this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label di atas field, contoh: "ID PANELIS / EMAIL"
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.text3,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),

        // Kotak input
        Container(
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: const TextStyle(fontSize: 13, color: AppColors.text1),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: const TextStyle(fontSize: 13, color: AppColors.text4),
              prefixIcon: Icon(prefixIcon, size: 18, color: AppColors.text4),
              suffixIcon: suffixIcon != null
                  ? GestureDetector(
                      onTap: onSuffixTap,
                      child: Icon(suffixIcon, size: 18, color: AppColors.text4),
                    )
                  : null,
              border: InputBorder.none,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
            ),
          ),
        ),
      ],
    );
  }
}

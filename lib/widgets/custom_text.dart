import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontsize;
  final Color color;
  final bool isBold;
  final String? font; //

  // the general default line
  static String defaultFont = 'Poppins';

  const CustomText({
    super.key,
    required this.text,
    required this.fontsize,
    required this.color,
    required this.isBold,
    this.font, //
  });

  @override
  Widget build(BuildContext context) {
    //
    final selectedFont = font ?? defaultFont;

    TextStyle style;

    switch (selectedFont.toLowerCase()) {
      case 'tajawal':
        style = GoogleFonts.tajawal(
          fontSize: fontsize,
          color: color,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        );
        break;
      case 'cairo':
        style = GoogleFonts.cairo(
          fontSize: fontsize,
          color: color,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        );
        break;
      case 'roboto':
        style = GoogleFonts.roboto(
          fontSize: fontsize,
          color: color,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        );
        break;
      default:
        style = GoogleFonts.poppins(
          fontSize: fontsize,
          color: color,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        );
    }

    return Text(text, style: style);
  }
}

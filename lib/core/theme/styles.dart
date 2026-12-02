import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'colors.dart';

abstract final class AppStyles {
  static const TextStyle lexend48BoldWhite = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 48,
    fontWeight: FontWeight.w700,
    height: 1.0,
    letterSpacing: -1.2,
    color: AppColors.white,
  );

  static const TextStyle lexend14LightWhite60 = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 14,
    fontWeight: FontWeight.w300,
    height: 20 / 14,
    letterSpacing: 2.8,
    color: AppColors.white60,
  );

  static TextStyle plusJakartaSans34ExtraBold = GoogleFonts.plusJakartaSans(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 42.5 / 34,
    letterSpacing: -0.85,
    color: AppColors.darkText,
  );

  static TextStyle plusJakartaSans20Bold = GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 28 / 20,
    letterSpacing: -0.5,
    color: AppColors.primaryBlue,
  );

  static TextStyle plusJakartaSans18Bold = GoogleFonts.plusJakartaSans(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 28 / 18,
    letterSpacing: -0.45,
    color: AppColors.darkText,
  );

  static TextStyle plusJakartaSans16Bold = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 24 / 16,
    color: AppColors.darkText,
  );

  static TextStyle inter15Regular = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 22.5 / 15,
    color: AppColors.subtitleText,
  );

  static TextStyle inter13Regular = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 19.5 / 13,
    color: AppColors.subtitleText,
  );

  static TextStyle inter13SemiBold = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 19.5 / 13,
  );

  static TextStyle inter17SemiBold = GoogleFonts.inter(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 25.5 / 17,
    color: AppColors.white,
  );

  static TextStyle inter11Medium = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 16.5 / 11,
    color: AppColors.slateGray,
  );

  static TextStyle inter10SemiBoldUppercase = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 15 / 10,
    letterSpacing: 1.0,
  );
}

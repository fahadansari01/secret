
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppFonts {

  /// Base Font
  static const Logo_Font = 'freedom';

  /// Base Font Google
  static TextStyle get _base => GoogleFonts.inter();

  /// Heading
  static TextStyle heading({
    Color? color,
    double size = 24,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  /// Job Title
  static TextStyle jobTitle({
    Color? color,
    double size = 18,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.bold,
      color: color,
    );
  }

  /// Company Name
  static TextStyle companyName({
    Color? color,
    double size = 15,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  /// Description
  static TextStyle description({
    Color? color,
    double size = 14,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  /// Button
  static TextStyle button({
    Color? color,
    double size = 15,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  /// Caption
  static TextStyle caption({
    Color? color,
    double size = 12,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  /// Body
  static TextStyle body({
    Color? color,
    double size = 16,
  }) {
    return _base.copyWith(
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }
}
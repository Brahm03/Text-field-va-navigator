import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kun_uz/colors/app_colors.dart';
import 'package:mask_input_formatter/mask_input_formatter.dart';
import 'package:material_ui/material_ui.dart';

class InputWidget extends StatelessWidget {
  const InputWidget({
    super.key,
    required this.yordamchiText,
    required this.formatlash,
    this.controller,
  });

  final String yordamchiText;
  final String formatlash;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLength: 1,
      controller: controller,
      style: GoogleFonts.gabarito(fontSize: 20),
      inputFormatters: [MaskInputFormatter(mask: formatlash)],
      keyboardType: TextInputType.number,
      keyboardAppearance: Brightness.dark,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        // suffixIcon: Icon(CupertinoIcons.eye),
        // prefixIcon: Icon(CupertinoIcons.lock),
        hintText: yordamchiText,
        hintStyle: GoogleFonts.gabarito(
          fontSize: 16,
          fontWeight: FontWeight.w300,
        ),
        fillColor: AppColors.lightGrey,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(14),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 1.0),
          borderRadius: BorderRadius.circular(14),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}

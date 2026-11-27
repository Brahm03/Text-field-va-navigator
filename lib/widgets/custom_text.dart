import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kun_uz/colors/app_colors.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Sign up now',
          style: GoogleFonts.gabarito(
            fontSize: 26,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Please fill the details and create account',
          style: GoogleFonts.gabarito(fontSize: 16, color: AppColors.grey),
        ),
      ],
    );
  }
}

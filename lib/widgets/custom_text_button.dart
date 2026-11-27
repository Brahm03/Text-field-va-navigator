import 'package:kun_uz/colors/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerRight,
      child: TextButton(
        style: TextButton.styleFrom(foregroundColor: AppColors.orange),
        onPressed: () {},
        child: Text("Forget password ?"),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const AppButton({super.key, required this.buttonText, required this.bosilganda});

  final String buttonText;
  final VoidCallback? bosilganda;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        fixedSize: Size(MediaQuery.sizeOf(context).width, 56),
      ),
      onPressed: bosilganda,
      child: Text(buttonText),
    );
  }
}

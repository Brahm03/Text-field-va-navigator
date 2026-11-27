import 'package:kun_uz/colors/app_colors.dart';
import 'package:kun_uz/screens/sign_in_screen.dart';
import 'package:kun_uz/screens/splash_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kun_uz/screens/sign_up_screen.dart';
import 'package:kun_uz/themes/app_themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      debugShowCheckedModeBanner: false,
      title: 'Lesson button',
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: AppColors.primary
        )
      ),
      home: SignUpScreen(),
    );
  }
}

// ! SOLID principles -> S O L I D
// ! DRY KISS
// ! Don't repeat yourself -> bitta codimiz qayta copy past bo'lmasligi kerak
// ! KISS - keep it simple stupid | code ni sodda saqlash

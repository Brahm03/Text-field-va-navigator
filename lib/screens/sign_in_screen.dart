import 'package:flutter/cupertino.dart';
import 'package:kun_uz/colors/app_colors.dart';
import 'package:kun_uz/screens/home_screen.dart';
import 'package:kun_uz/widgets/app_button.dart';
import 'package:material_ui/material_ui.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            IconButton(
              style: IconButton.styleFrom(
                iconSize: 30,
                fixedSize: Size(50, 50),
                backgroundColor: AppColors.lightGrey,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(CupertinoIcons.chevron_back),
            ),
            AppButton(
              buttonText: 'Sign in',
              bosilganda: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                  (_) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

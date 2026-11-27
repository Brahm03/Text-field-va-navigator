import 'package:google_fonts/google_fonts.dart';
import 'package:kun_uz/colors/app_colors.dart';
import 'package:kun_uz/widgets/app_button.dart';
import 'package:kun_uz/widgets/custom_text.dart';
import 'package:kun_uz/widgets/custom_text_button.dart';
import 'package:kun_uz/widgets/input_widget.dart';
import 'package:material_ui/material_ui.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController fullNameContoller = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passWordContoller = TextEditingController();

  bool tekshirish() {
    if (fullNameContoller.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passWordContoller.text.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    emailController.addListener(() {
      setState(() {});
    });
    fullNameContoller.addListener(() {
      setState(() {});
    });
    passWordContoller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton.filled(
          style: IconButton.styleFrom(backgroundColor: AppColors.lightGrey),
          onPressed: () {},
          icon: Icon(Icons.chevron_left),
        ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40),
              CustomText(),
              SizedBox(height: 40),
              InputWidget(
                controller: fullNameContoller,
                yordamchiText: "Fullname...",
                formatlash: "",
              ),
              SizedBox(height: 10),
              InputWidget(
                controller: emailController,
                yordamchiText: "Email...",
                formatlash: "",
              ),
              SizedBox(height: 10),
              InputWidget(
                controller: passWordContoller,
                yordamchiText: "Password...",
                formatlash: "########",
              ),
              SizedBox(height: 40),
              // ! Anynomous function | Voidcallback
              CustomTextButton(),
              AppButton(
                buttonText: 'Sign up',
                bosilganda: tekshirish() == true ? () {} : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

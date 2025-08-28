import 'package:amo/screens/register_screen.dart';
import 'package:amo/statics/images.dart';
import 'package:amo/widgets/custom_button.dart';
import 'package:amo/widgets/custom_text.dart';
import 'package:amo/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Logo
              Center(
                child: Image.asset(
                  Images.logo,
                  height: 120,
                  width: 120,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),

              // Welcome Text
              CustomText(
                text: 'Welcome Back',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 8),

              CustomText(
                text: 'Hi there, you’ve been missed',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF617D79),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),

              const SizedBox(height: 40),

              // Email Field
              CustomTextField(
                keyboardType: TextInputType.emailAddress,
                controller: emailController,
                bgColor: Color(0xFFF2F2F2),
                hintText: 'Email',
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Image.asset(
                    "assets/images/email.png",
                    height: 12,
                    width: 12,
                  ),
                ),
                borderRadius: 10,
                color: Colors.transparent,
              ),
              const SizedBox(height: 20),

              // Password Field
              CustomTextField(
                keyboardType: TextInputType.visiblePassword,
                controller: passwordController,
                bgColor: Color(0xFFF2F2F2),
                hintText: 'Password',
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Image.asset(
                    "assets/images/lock.png",
                    height: 18,
                    width: 18,
                  ),
                ),
                borderRadius: 10,
                color: Colors.transparent,
              ),

              SizedBox(height: 5),
              // Forget Password
              Align(
                alignment: Alignment.centerRight,
                child: CustomText(
                  text: 'Forgot password?',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFCACACA),
                  textAlign: TextAlign.end,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),

              const SizedBox(height: 20),

              // Sign In Button
              SizedBox(
                height: 60,
                width: 325,
                child: CustomButton(
                  text: 'Log In',
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  buttonTextSize: 24,
                  onPressed: () {
                    // Handle sign in logic
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  isLoading: false,
                  textColor: Colors.white,
                  backgroundColor: const Color(0xFF6FA636),
                  borderColor: Colors.transparent,
                  borderRadius: 10,
                ),
              ),
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: 'Don\'t have an Account? ',
                    fontSize: 15,
                    color: Colors.black,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterScreen(),
                          ),
                        );
                      },
                      child: CustomText(
                        text: 'Register now.',
                        fontSize: 15,
                        color: Color(0xFF6FA636),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

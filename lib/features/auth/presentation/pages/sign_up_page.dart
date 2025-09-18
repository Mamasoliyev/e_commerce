import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/home_page/presentations/pages/splash_page.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool _isObscure = true;
  bool _isObscure2 = true;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(
          top: 66.h,
          left: 18.w,
          right: 18.w,
          bottom: 48.h,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Lottie.asset(
                      "assets/lottie/loading circle.json",
                      width: 150,
                      height: 150,
                    ),
                    TypewriterText(
                      "TechDrop",
                      textStyle: TextStyle(
                        fontSize: 43.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      charDuration: const Duration(milliseconds: 100),
                      repeat: true,
                      pauseAtEnd: const Duration(milliseconds: 800),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 75.h),
              Text(
                LocaleKeys.create_account.tr(),
                style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                LocaleKeys.sign_up_to_get_started.tr(),
                style: TextStyle(color: Colors.grey),
              ),

               SizedBox(height: 30.h),
              TextField(
                controller: emailController,
                decoration:  InputDecoration(
                  hintText: "Email",
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primary,
                      width: 2.0.w,
                    ),
                  ),
                ),
              ),
               SizedBox(height: 14.h),
              TextField(
                controller: passwordController,
                obscureText: _isObscure,
                decoration: InputDecoration(
                  hintText: "Password",
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primary,
                      width: 2.0.w,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscure ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _isObscure = !_isObscure;
                      });
                    },
                  ),
                ),
              ),
               SizedBox(height: 14.h),
              TextField(
                controller: confirmPasswordController,
                obscureText: _isObscure2,
                decoration: InputDecoration(
                  hintText: "Confirm Password",
                  focusedBorder:  OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primary,
                      width: 2.0.w,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscure2 ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _isObscure2 = !_isObscure2;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 100.h),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDCD7A0),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child:  Text(LocaleKeys.sign_up.tr()),
              ),

               SizedBox(height: 14.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text("${LocaleKeys.already_have_account.tr()} "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child:  Text(
                      LocaleKeys.sign_in.tr(),
                      style: TextStyle(
                        color: AppColors.productDark,
                        fontWeight: FontWeight.bold,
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

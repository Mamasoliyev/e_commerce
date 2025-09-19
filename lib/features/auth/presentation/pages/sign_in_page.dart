import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/features/auth/presentation/pages/sign_up_page.dart';
import 'package:e_commerce/features/home_page/presentations/pages/splash_page.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text("Sign in", style: TextStyle(fontSize: 25))),
      body: Padding(
        padding: EdgeInsets.only(
          top: 40.h,
          right: 18.w,
          left: 18.w,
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
                      width: 146.w,
                      height: 146.h,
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
              SizedBox(height: 76.h),
              Text(
                "${LocaleKeys.welcome_to.tr()} TechDrop",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text(
                LocaleKeys.sign_in_to_continue.tr(),
                style: TextStyle(color: AppColors.productBlue),
              ),

              SizedBox(height: 30.h),
              TextField(
                controller: emailController,
                obscureText: false,
                decoration: const InputDecoration(
                  hintText: "Email",
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primary,
                      width: 2.0,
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
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(
                      color: AppColors.primary,
                      width: 2.0,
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
              SizedBox(height: 60.h),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(LocaleKeys.sign_in.tr()),
              ),

              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(LocaleKeys.dont_have_account.tr()),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpPage(),
                        ),
                      );
                    },
                    child: Text(
                      " ${LocaleKeys.sign_up.tr()}",
                      style: TextStyle(
                        color: AppColors.productDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Center(
                child: Text(
                  LocaleKeys.or.tr(),
                  style: TextStyle(
                    color: AppColors.darkBackground,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      // Google login funksiya
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(const CircleBorder()),
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      side: WidgetStateProperty.all(
                        BorderSide(color: Colors.grey.shade400),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      "assets/svg/google.svg",
                      height: 42.h,
                      width: 42.w,
                    ),
                  ),
                  SizedBox(width: 20.w),
                  IconButton(
                    onPressed: () {
                      // facebook login funksiya
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(const CircleBorder()),
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      side: WidgetStateProperty.all(
                        BorderSide(color: Colors.grey.shade400),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      "assets/svg/facebook.svg",
                      height: 42.h,
                      width: 42.w,
                    ),
                  ),
                  SizedBox(width: 18.w),
                  IconButton(
                    onPressed: () {
                      // apple login funksiya
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(const CircleBorder()),
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      side: WidgetStateProperty.all(
                        BorderSide(color: Colors.grey.shade400),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      "assets/svg/apple.svg",
                      height: 42.h,
                      width: 42.w,
                    ),
                  ),
                  SizedBox(width: 20.w),
                  IconButton(
                    onPressed: () {
                      context.go("/phone");
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(const CircleBorder()),
                      backgroundColor: WidgetStateProperty.all(Colors.white),
                      side: WidgetStateProperty.all(
                        BorderSide(color: Colors.grey.shade400),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      "assets/svg/phone.svg",
                      height: 42.h,
                      width: 42.w,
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

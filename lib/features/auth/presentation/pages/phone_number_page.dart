import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhoneNumberPage extends StatefulWidget {
  const PhoneNumberPage({super.key});

  @override
  State<PhoneNumberPage> createState() => _PhoneNumberPageState();
}

class _PhoneNumberPageState extends State<PhoneNumberPage> {
  final phoneNumberController = TextEditingController();

  String formatInput(String input) {
    String numbers = input.replaceAll(RegExp(r'[^0-9]'), '');

    List<String> parts = [];
    if (numbers.length >= 2) parts.add(numbers.substring(0, 2));
    if (numbers.length >= 5) {
      parts.add(numbers.substring(2, 5));
    } else if (numbers.length > 2) {
      parts.add(numbers.substring(2));
    }
    if (numbers.length >= 6) {
      parts.add(numbers.substring(5, 6));
    } else if (numbers.length > 5) {
      parts.add(numbers.substring(5));
    }

    int totalSlots = 6;
    int used = numbers.length > totalSlots ? totalSlots : numbers.length;

    String result = parts.join(' ');

    for (int i = used; i < totalSlots; i++) {
      result += " -";
    }

    return result.trim();
  }

  @override
  void initState() {
    super.initState();
    phoneNumberController.addListener(() {
      final text = phoneNumberController.text;
      final formatted = formatInput(text);
      if (text != formatted) {
        phoneNumberController.value = phoneNumberController.value.copyWith(
          text: formatted,
          selection: TextSelection.collapsed(offset: formatted.length),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: 40.h,
            right: 18.w,
            left: 18.w,
            bottom: 48.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 200.h),
              Text(
                "ваш номер телефона",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8.h),
              Text(
                "Проверьте код страны и введите свой номер телефона.",
                style: TextStyle(fontSize: 12.sp),
              ),
              SizedBox(height: 34.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CountryCodePicker(
                    onChanged: (country) {
                      print(country.dialCode);
                    },
                    initialSelection: 'UZ',
                    favorite: ['+998', 'UZ'],
                    showCountryOnly: false,
                    showOnlyCountryWhenClosed: false,
                    alignLeft: false,
                  ),
                  Expanded(
                    child: TextField(
                      controller: phoneNumberController,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "-- --- -- --",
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


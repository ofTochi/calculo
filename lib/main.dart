import 'package:calculo/pages/calculator_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const Calculo());
}

class Calculo extends StatelessWidget {
  const Calculo({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Initialize ScreenUtil
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true, // Makes sure text doesn't get weirdly small
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          home: const CalculatorMainScreen(),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roqqu/core/utils/screen_utils.dart';
import 'package:roqqu/core/widgets/text_view.dart';

class CustomBtn extends StatelessWidget {
  final String? text;
  final VoidCallback onTap;

  const CustomBtn({super.key, this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50.h,
        width: fullWidth(context),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            colors: [
              Color(0XFF483BEB),
              Color(0XFF7847E1),
              Color(0XFFDD568D),
            ],
          ),
        ),
        child: TextView(
          text:text!,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

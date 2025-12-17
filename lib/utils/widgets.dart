import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpaper_app/utils/text_helper.dart';



class NoHandleSelectionControls extends MaterialTextSelectionControls {
  @override
  Widget buildHandle(
      BuildContext context,
      TextSelectionHandleType type,
      double textLineHeight, [
        VoidCallback? onTap,
      ]) {
    // Remove the selection handle
    return const SizedBox.shrink();
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType textInputType;
  final Widget? icon;
  final Function(String)? submitted;
  final String? buttonText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.textInputType = TextInputType.text,
    this.icon,
    this.submitted,
    this.buttonText,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal:10.w),
      child: TextField(
        controller: controller,
        keyboardType: textInputType,
        textInputAction: TextInputAction.search,
        onSubmitted: (value) {
          if (submitted != null) submitted!(value);
        },
        decoration: InputDecoration(
          hintText: hintText,
          suffixIcon: icon,
          hintStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400,color:Colors.black),
          labelStyle: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w400,color:Colors.black),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.w),
            borderSide: const BorderSide(color: Colors.black, width: 2),
          ),
        ),
      ),
    );
  }
}

class Height extends StatelessWidget {
  double height;
  Height({ this.height=10});
  @override
  Widget build(BuildContext context) {
    return SizedBox(height:height.h,);
  }
}

class CustomSmooth extends StatelessWidget {
  final int delay;
  final Widget child;

  const CustomSmooth({
    super.key,
    required this.delay,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 30, end: 0),
      duration: const Duration(milliseconds: 500),
      builder: (context, value, _) {
        final opacity = (1 - value / 30).clamp(0.0, 1.0);
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, value),
            child: child,
          ),
        );
      },
    );
  }
}

class CustomCircularIndication extends StatelessWidget {
  const CustomCircularIndication({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: Colors.blue,),);
  }
}

class CustomErrorText extends StatelessWidget {
  String text;
  CustomErrorText({required this.text});
  @override
  Widget build(BuildContext context) {
    return Center(child:Text(text,textAlign:TextAlign.center,style:mText16(),));
  }
}

class CustomButton extends StatelessWidget {
   var icon;
   String text;
   TextStyle style;
   VoidCallback onTap;
   CustomButton({required this.onTap, required this.text,required this.icon,required this.style});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap:onTap,
          child: Container(
            width: 60.w,
            height: 60.h,
            decoration: BoxDecoration(
                color: Colors.white54,
                border: Border.all(color: Colors.black12,
                    width: 4),
                borderRadius: BorderRadius.all(Radius.circular(10.w))
            ),
            child:icon,
          ),
        ),
        Text(text,style:style,),
      ],
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpaper_app/utils/text_helper.dart';
import 'package:wallpaper_app/utils/widgets.dart';
import '../home/home_page.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    /// ANIMATION CONTROLLER
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
    /// MOVE TO HOME PAGE
    Timer(Duration(seconds:3), () {
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (_) =>HomePage()),
      );
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration:BoxDecoration(
            gradient:LinearGradient(colors:[Colors.blue,Colors.grey,Colors.green.shade200,Colors.white],
              begin:Alignment.topLeft,
              end:Alignment.bottomRight,
            )
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            /// MAIN LOGO + TITLE
            FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset("assets/image/appIc.webp",height:150.h,),
                    Height(),
                    Text("Wallpaper Room", style:mText35(mColors:Colors.white)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


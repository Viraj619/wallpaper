import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

TextStyle mText35({FontWeight mFontWeight = FontWeight.bold,Color mColors=Colors.black}) {
  return TextStyle(fontSize:35.sp, fontWeight: mFontWeight,color:mColors);
}

TextStyle mText16({FontWeight mFontWeight = FontWeight.w700,Color mColors=Colors.black}) {
  return TextStyle(fontSize:16.sp, fontWeight: mFontWeight,color:mColors);
}

TextStyle mText15Heading({FontWeight mFontWeight = FontWeight.bold}) {
  return TextStyle(fontSize:15, fontWeight: mFontWeight,color:Colors.black);
}

TextStyle mText13({FontWeight mFontWeight = FontWeight.w700,Color mColors=Colors.black}) {
  return TextStyle(fontSize:14, fontWeight: mFontWeight,color:mColors);
}

TextStyle mText11({FontWeight mFontWeight = FontWeight.w500}) {
  return TextStyle(fontSize:11, fontWeight: mFontWeight,color:Colors.white);
}
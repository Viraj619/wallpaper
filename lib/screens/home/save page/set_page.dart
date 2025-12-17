// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:http/http.dart' as http;
// import 'dart:typed_data';
// import 'package:path_provider/path_provider.dart';
// import 'package:saver_gallery/saver_gallery.dart';
// import 'package:wallpaper/wallpaper.dart';
// import 'package:wallpaper_app/utils/text_helper.dart';
// import '../../../data/model/models.dart';
// import '../../../utils/widgets.dart';
//
// class SetPage extends StatelessWidget {
//   SrcModel imgModel;
//   int mIndex;
//   SetPage({required this.imgModel,required this.mIndex});
//   @override
//   Widget build(BuildContext context) {
//     // width=MediaQuery.of(context).size.width;
//     // height= MediaQuery.of(context).size.height;
//     return SafeArea(
//       child: Scaffold(
//         body: Stack(
//           children: [
//             SizedBox(width:double.infinity,height:double.infinity,child:Image.network(imgModel.portrait??"",fit: BoxFit.cover,)),
//             /// download apply and info button
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: SizedBox(
//                 height: 100.h,
//                 width: 300.w,
//                 child: Row(
//                   mainAxisAlignment:MainAxisAlignment.spaceEvenly,
//                   children: [
//                     CustomButton(onTap:(){},text: "Info",style:mText13(mColors:Colors.white,mFontWeight:FontWeight.normal), icon:Icon(Icons.info,size:25.dg,)),
//                     CustomButton(onTap:(){
//                       saveWallpaper(context);
//                     },text: "Save",style:mText13(mColors:Colors.white,mFontWeight:FontWeight.normal), icon:Icon(Icons.save_alt_outlined,size:25.dg,)),
//                     CustomButton(
//                       onTap: () {
//                         showModalBottomSheet(
//                           context: context,
//                           isScrollControlled: true,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.vertical(top: Radius.circular(20.w)),
//                           ),
//                           builder: (context) {
//                             return Padding(
//                               padding:  EdgeInsets.all(20.w),
//                               child: SizedBox(
//                                 width:double.infinity,
//                                 height: 150.h,
//                                 child: Row(
//                                   mainAxisAlignment:MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment:CrossAxisAlignment.center,
//                                   children: [
//                                     CustomButton(
//                                       onTap: (){
//                                         applyWallpaper(context,1);
//                                       },
//                                       text: "Home",
//                                       style:mText13(mFontWeight:FontWeight.normal),
//                                       icon: Icon(Icons.home,size:25.dg,),
//                                     ),
//                                     CustomButton(
//                                       onTap: (){
//                                         applyWallpaper(context,2);
//                                       },
//                                       text: "lockScreen",
//                                       style:mText13(mFontWeight:FontWeight.normal),
//                                       icon: Icon(Icons.phonelink_lock_sharp,size:25.dg),
//                                     ),
//                                     CustomButton(
//                                       onTap: (){
//                                         applyWallpaper(context,3);
//
//                                       },
//                                       text: "bothScreen",
//                                       style:mText13(mFontWeight:FontWeight.normal),
//                                       icon: Icon(Icons.book,size:25.dg),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         );
//                       },
//                       text: "Apply",
//                       style:mText13(mColors:Colors.white,mFontWeight:FontWeight.normal),
//                       icon: Icon(Icons.brush, size: 25.dg),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         )
//       ),
//     );
//   }
//   ///  wallpaper save
//   Future<void> saveWallpaper(BuildContext context) async {
//     try {
//       /// Download image bytes
//       final response = await http.get(Uri.parse(imgModel.portrait!));
//       final Uint8List imageBytes = response.bodyBytes;
//       /// Generate unique file name
//       final String fileName =
//           "wallpaper_${DateTime.now().millisecondsSinceEpoch}";
//       /// Save image to gallery
//       final result = await SaverGallery.saveImage(
//         imageBytes,
//         fileName: fileName,
//         skipIfExists: false,
//         quality: 100,
//       );
//       /// Show success
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Wallpaper saved to gallery!",style:mText13(mColors:Colors.white),)),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Failed to save wallpaper",style:mText13(mColors:Colors.white),)),
//       );
//     }
//   }
//   /// wall paper set
//   void  applyWallpaper(BuildContext context,{required int check}){
//     final size = MediaQuery.of(context).size;
//     final double screenWidth = size.width;
//     final double screenHeight = size.height;
//     Wallpaper.imageDownloadProgress(imgModel.portrait!).listen((event){
//     },onDone: (){
//       if(check==1){
//         Wallpaper.homeScreen(
//           width:screenWidth * 2,
//           height: screenHeight,
//           options: RequestSizeOptions.resizeExact,
//         ).then((value){
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wallpaper set on Home screen!!",style:mText16(),)));
//         });
//       }
//       if(check==2){
//         Wallpaper.lockScreen(
//           width: screenWidth * 2,
//           height: screenHeight,
//           options:   RequestSizeOptions.resizeExact
//         )
//             .then((value){
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wallpaper set on Lock screen!!",style:mText16(),)));
//         });
//       }
//       if(check==3){
//         Wallpaper.bothScreen(
//             width:screenWidth * 2,
//             height:screenHeight,
//             options: RequestSizeOptions.resizeExact
//         ).then((value){
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wallpaper set on Lock screen and Home screen !!",style:mText16(),)));
//         });
//       }
//     },onError: (e){
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Downloading ERROR: $e, Error while setting the wallpaper",style:mText16(),)));
//     });
//
//   }
//
//
//
// }

import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:wallpaper/wallpaper.dart';
import '../../../data/model/models.dart';
import '../../../utils/widgets.dart';
import 'package:wallpaper_app/utils/text_helper.dart';

class SetPage extends StatelessWidget {
  final SrcModel imgModel;
  final int mIndex;

  const SetPage({super.key, required this.imgModel, required this.mIndex});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // Wallpaper preview
            SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Image.network(imgModel.portrait ?? "", fit: BoxFit.cover),
            ),
            // Bottom buttons
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child: SizedBox(
                  height: 100.h,
                  width: 320.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButton(
                        onTap: () => saveWallpaper(context),
                        text: "Save",
                        style: mText13(
                            mColors: Colors.white, mFontWeight: FontWeight.normal),
                        icon: Icon(Icons.save_alt_outlined, size: 25.dg),
                      ),
                      CustomButton(
                        onTap: () {
                          applyWallpaper(context,check: 3);
                          Navigator.pop(context);
                        },
                        text: "Both",
                        style: mText13(
                            mColors: Colors.white, mFontWeight: FontWeight.normal),
                        icon: Icon(Icons.phone_android, size: 25.dg),
                      ),
                      CustomButton(
                        onTap: () => _showApplySheet(context),
                        text: "Apply",
                        style: mText13(
                            mColors: Colors.white, mFontWeight: FontWeight.normal),
                        icon: Icon(Icons.brush, size: 25.dg),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// SAVE WALLPAPER
  Future<void> saveWallpaper(BuildContext context) async {
    try {
      final response = await http.get(Uri.parse(imgModel.portrait!));
      final Uint8List bytes = response.bodyBytes;

      final fileName = "wallpaper_${DateTime.now().millisecondsSinceEpoch}";
      await SaverGallery.saveImage(bytes, fileName: fileName, skipIfExists: false, quality: 100);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Wallpaper saved!", style: mText13())),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to save wallpaper", style: mText13())),
      );
    }
  }

  ///  APPLY WALLPAPER
  void applyWallpaper(BuildContext context,{required int check}){
    final size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;
    Wallpaper.imageDownloadProgress(imgModel.portrait!).listen((event){
    },onDone: (){
      if(check==1){
        Wallpaper.homeScreen(
          width:screenWidth * 2,
          height: screenHeight,
          options: RequestSizeOptions.resizeExact,
        ).then((value){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wallpaper set on Home screen!!",style:mText16(),)));
        });
      }
      if(check==2){
        Wallpaper.lockScreen(
            width: screenWidth * 2,
            height: screenHeight,
            options:   RequestSizeOptions.resizeExact
        )
            .then((value){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wallpaper set on Lock screen!!",style:mText16(),)));
        });
      }
      if(check==3){
        Wallpaper.bothScreen(
            width:screenWidth * 2,
            height:screenHeight,
            options: RequestSizeOptions.resizeExact
        ).then((value){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Wallpaper set on Lock screen and Home screen !!",style:mText16(mColors:Colors.white),)));
        });
      }
    },onError: (e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Downloading ERROR: $e, Error while setting the wallpaper",style:mText16(mColors:Colors.white),)));
    });

  }

  /// APPLY BOTTOM SHEET
  void _showApplySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.w)),
      ),
      builder: (ctx) {
        return SizedBox(
          height: 150.h,
          child: Padding(
            padding:  EdgeInsets.only(top:30.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  onTap: () {
                    applyWallpaper(context,check: 1);
                    Navigator.pop(ctx);
                  },
                  text: "Home",
                  style: mText13(),
                  icon: Icon(Icons.home, size: 25.dg),
                ),
                SizedBox(width:80.w,),
                CustomButton(
                  onTap: () {
                    applyWallpaper(context,check: 2);
                    Navigator.pop(ctx);
                  },
                  text: "Lock",
                  style: mText13(),
                  icon: Icon(Icons.lock, size: 25.dg),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}




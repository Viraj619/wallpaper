import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpaper_app/screens/home/bloc/wallpaper_event.dart';
import 'package:wallpaper_app/screens/home/bloc/wallpaper_state.dart';
import 'package:wallpaper_app/screens/home/save%20page/set_page.dart';
import 'package:wallpaper_app/screens/home/search%20page/search%20bloc/seach_bloc.dart';
import 'package:wallpaper_app/screens/home/search%20page/search_page.dart';
import 'package:wallpaper_app/utils/text_helper.dart';
import '../../appConstance/app_constance.dart';
import '../../data/remote/api_helper.dart';
import '../../repository/connectvity.dart';
import '../../repository/wallpaper_Repository.dart';
import '../../utils/widgets.dart';
import 'bloc/wallpaper_bloc.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => HomePageState();
}
class HomePageState extends State<HomePage> {
  TextEditingController searchController =TextEditingController();
  @override
  void initState() {
    super.initState();
    /// Initialize the checker
    AppConstance.internetChecker = InternetChecker(onStatusChange: (status) {
      setState(() {
       AppConstance. hasInternet = status;
      });
      /// Auto reload wallpapers when internet comes back
      if (status) {
        context.read<WallpaperBloc>().add(GetWallpaper());
      }
    });
   AppConstance. internetChecker.start();
    /// Initial API call
    context.read<WallpaperBloc>().add(GetWallpaper());
  }
  @override
  void dispose() {
   AppConstance. internetChecker.stop();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      appBar:AppBar(
        forceMaterialTransparency:true,
        backgroundColor:Colors.white,
        leading:CustomTextField(
          controller: searchController,
          hintText: "Find Wallpapers......",
          textInputType: TextInputType.text,
          icon: Icon(Icons.search, size: 25.dg, color: Colors.black),
          /// When user presses search / submit
          submitted:(_){
             if(searchController.text.isNotEmpty){
              Navigator.push(context,MaterialPageRoute(builder: (context) => BlocProvider(create: (context) => SeachBloc(wallpaperRepository: WallpaperRepository(apiHelper: ApiHelper())),child: SearchPage( searchTitle:searchController.text),),));
              timerNavigation((){
                searchController.clear();
              });
            }
          },
        ),
        leadingWidth:double.infinity,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal:10.w,vertical:10.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Best of the month",style:mText15Heading()),
              /// Listview builder for image
              SizedBox(
                height: 200.h,
                child: BlocBuilder<WallpaperBloc,WallpaperState>(builder: (_,state){
                  if (AppConstance.hasInternet!=true) {
                    return CustomErrorText(text:"No InterNet\n Please Connect to InterNet");
                  }
                  if(state is LoadingWallpaperState){
                    return CustomCircularIndication();
                  }
                  if(state is ErrorWallpaperState){
                    return CustomErrorText(text:"No InterNet");
                  }
                  if(state is LoadedWallpaperState){
                    var mPhotos=state.mPhotoes;
                    return  ListView.builder(
                        scrollDirection:Axis.horizontal,
                        itemCount:mPhotos.length,
                        itemBuilder: (_,index){
                          return CustomSmooth(delay:600 + (index * 120),child:InkWell(
                            onTap: (){
                              Navigator.push(context,MaterialPageRoute(builder:(context) => SetPage(imgModel: mPhotos[index].src!,mIndex: index,),));
                            },
                            child:Hero(
                              tag:index,
                              child: Padding(
                                padding:  EdgeInsets.symmetric(horizontal:5.w),
                                child: Container(
                                  width: 130.w,
                                  decoration: BoxDecoration(
                                      image:  DecorationImage(image: NetworkImage(mPhotos[index].src!.portrait??""),fit: BoxFit.cover),
                                      borderRadius: BorderRadius.circular(10.w)
                                  ),
                                ),
                              ),
                            ),
                          ));
                        });
                  }
                  return SizedBox();
                }),
              ),
              Height(),
              Text("The Color tone",style:mText15Heading(),),
              Height(),
              /// listView.builder for colors
              SizedBox(
                height: 50.h,
                width:double.infinity,
                child:ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount:AppConstance.mColors.length,
                    shrinkWrap:true,
                    itemBuilder: (_,index){
                      return InkWell(
                        onTap: (){
                          Navigator.push(context,MaterialPageRoute(builder: (context) => BlocProvider(create: (context) => SeachBloc(wallpaperRepository: WallpaperRepository(apiHelper: ApiHelper())),child:
                          SearchPage(searchTitle: searchController.text.isNotEmpty ? searchController.text:"Cars",color: AppConstance.mColors[index]['code'],),),));
                        },
                        child:CustomSmooth(delay:160 +(index * 120),child:Container(
                          margin: EdgeInsets.symmetric(horizontal:10.w),
                          width:50.w,
                          height:50.h,
                          decoration: BoxDecoration(
                            color:AppConstance.mColors[index]['color'],
                            border: Border.all(color: Colors.black12,
                                width:4.w),
                            borderRadius: BorderRadius.circular(10.w),
                          ),
                        )),
                      );
                    }),
              ),
              Height(),
              Text("Categories",style:mText15Heading(),),
              Height(),
              /// Gridview.builder
              SizedBox(
                child: GridView.builder(
                    itemCount:AppConstance.listCategory.length,
                    gridDelegate:SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 200,
                        childAspectRatio: 17/9,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10
                    ) ,
                    shrinkWrap:true,
                    physics:NeverScrollableScrollPhysics(),
                    itemBuilder:(_,index){
                      return CustomSmooth(delay:160+(index * 120),child:InkWell(
                        borderRadius:BorderRadius.circular(10.w),
                        onTap: (){
                           Navigator.push(context,MaterialPageRoute(builder: (context) => BlocProvider(create: (context) => SeachBloc(wallpaperRepository: WallpaperRepository(apiHelper: ApiHelper())),child: SearchPage( searchTitle: AppConstance.listCategory[index]['title'],),),));
                        },
                        child:Padding(
                          padding:EdgeInsets.symmetric(horizontal: 4.w),
                          child:Container(
                            decoration: BoxDecoration(
                              image:DecorationImage(image:AssetImage(AppConstance.listCategory[index]['img']),fit:BoxFit.cover),
                                borderRadius: BorderRadius.circular(10.w)),
                            child: Center(child: Text("${AppConstance.listCategory[index]["title"]}",style: TextStyle(color: Colors.white),)),
                          ),
                        ),
                      ));
                    }),
              ),
            ],
          ),
        ),
      )
    );
  }
  void timerNavigation(VoidCallback onTap){
    Timer(const Duration(seconds:2),(){
      onTap();
    });
  }
}









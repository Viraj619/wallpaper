import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpaper_app/screens/home/save%20page/set_page.dart';
import 'package:wallpaper_app/screens/home/search%20page/search%20bloc/seach_bloc.dart';
import 'package:wallpaper_app/screens/home/search%20page/search%20bloc/search_event.dart';
import 'package:wallpaper_app/screens/home/search%20page/search%20bloc/search_states.dart';
import 'package:wallpaper_app/utils/text_helper.dart';
import 'package:wallpaper_app/utils/widgets.dart';
import '../../../../../data/model/models.dart';
import '../../../appConstance/app_constance.dart';
import '../../../repository/connectvity.dart';

class SearchPage extends StatelessWidget {
  final String searchTitle;
  final String color;
  SearchPage({required this.searchTitle, this.color = ""});
  final ScrollController scrollController = ScrollController();
  final ValueNotifier<int> pageCount = ValueNotifier<int>(1);
  final ValueNotifier<List<PhotosModel>> wallpapers = ValueNotifier<List<PhotosModel>>([]);
  final ValueNotifier<num> totalWallpaperCount = ValueNotifier<num>(0);
  /// pagination logic
  void _setupScrollListener(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        final bloc = context.read<SeachBloc>();
        final totalNoPages = (totalWallpaperCount.value ~/ 15) + 1;

        if (pageCount.value < totalNoPages) {
          pageCount.value += 1;
          bloc.add(getSearch(query: searchTitle, color: color, page: pageCount.value));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
              'You\'ve reached the end of this category Wallpapers!',
              style: mText16(),
            ),
          ));
        }
      }
    });
  }
  /// check internet
  void _setupInternetChecker(BuildContext context) {
    AppConstance.internetChecker = InternetChecker(onStatusChange: (status) {
      AppConstance.hasInternet = status;
      if (status) {
        context.read<SeachBloc>().add(getSearch(query: searchTitle, color: color));
      }
    });
    AppConstance.internetChecker.start();
  }
  @override
  Widget build(BuildContext context) {
    _setupScrollListener(context);
    _setupInternetChecker(context);

    /// Initial API call
    context.read<SeachBloc>().add(getSearch(query: searchTitle, color: color));

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: AppConstance.hasInternet
            ? BlocConsumer<SeachBloc, SearchStates>(
          listener: (context, state) {
            if (state is LoadingSearchState) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(
                  content: Text(
                    pageCount.value > 1 ? "Next Page Loading..." : "Loading...",
                    style: mText13(mColors: Colors.white),
                  ),
                  duration: const Duration(seconds: 2),
                ));
            }
            if (state is ErrorSearchState) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
            }
            if (state is LoadedSearchState) {
              totalWallpaperCount.value = state.totalWallpapers;
              wallpapers.value = [...wallpapers.value, ...state.mPhotos];
            }
          },
          builder: (context, state) {
            if (state is LoadingSearchState && pageCount.value == 1) {
              return Center(child: CustomCircularIndication());
            }
            return ValueListenableBuilder<List<PhotosModel>>(
              valueListenable: wallpapers,
              builder: (context, wallpaperList, _) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Text(searchTitle, style: mText35()),
                      ValueListenableBuilder<num>(
                        valueListenable: totalWallpaperCount,
                        builder: (_, totalCount, __) => Text(
                          "$totalCount Wallpapers available",
                          style: mText13(mFontWeight: FontWeight.normal),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Expanded(
                        child: GridView.builder(
                          controller: scrollController,
                          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 200,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 3 / 4,
                          ),
                          itemCount: wallpaperList.length,
                          itemBuilder: (_, index) {
                            final photo = wallpaperList[index];
                            return CustomSmooth(
                              delay: 600 + (index * 120),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SetPage(
                                        imgModel: photo.src!,
                                        mIndex: index,
                                      ),
                                    ),
                                  );
                                },
                                child: Hero(
                                  tag: index,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(photo.src!.portrait!),
                                        fit: BoxFit.cover,
                                      ),
                                      border: Border.all(color: Colors.black12, width: 4),
                                      borderRadius: BorderRadius.circular(10.w),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      if (state is LoadingSearchState && pageCount.value > 1)
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                          child:CustomCircularIndication()),
                    ],
                  ),
                );
              },
            );
          },
        )
            : Center(
          child: CustomErrorText(text: "No Internet\nPlease Connect to Internet"),
        ),
      ),
    );
  }
}





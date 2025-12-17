import 'package:wallpaper_app/data/remote/api_helper.dart';
import 'package:wallpaper_app/data/remote/urls.dart';

class WallpaperRepository {
  ApiHelper apiHelper;
  WallpaperRepository({required this.apiHelper});

  /// search
 Future<dynamic> getSearchWallPaper(String query,{String mColor="",int mPage=1})async{
   try{
     return await apiHelper.getWallpaper(url:"${Urls.SEARCH_URL}?query=$query${mColor=="" ? "" : "&color=$mColor"}&page=$mPage");
   }catch(e){
     rethrow;
   }
 }

 /// trending
 Future<dynamic> getTrendingWallpaper()async{
   try{
     return await apiHelper.getWallpaper(url:Urls.TRENDING_URL);
   }catch(e){
     rethrow;
   }
 }
 }
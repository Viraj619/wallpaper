import 'package:wallpaper_app/data/model/models.dart';

abstract class WallpaperState {}

class InitiationWallpaperState extends WallpaperState{}

class LoadingWallpaperState extends WallpaperState{}

class LoadedWallpaperState extends WallpaperState{
 List <PhotosModel> mPhotoes;
  LoadedWallpaperState({required this.mPhotoes});
}
class ErrorWallpaperState extends WallpaperState{
  String error;
  ErrorWallpaperState({required this.error});
}
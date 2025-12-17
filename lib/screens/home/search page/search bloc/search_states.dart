import 'package:wallpaper_app/data/model/models.dart';

abstract class SearchStates {}

class InitiationSearchState extends SearchStates{}

class LoadingSearchState extends SearchStates{}

class LoadedSearchState extends SearchStates{
  List<PhotosModel> mPhotos;
  num totalWallpapers;
  LoadedSearchState({required this.mPhotos,required this.totalWallpapers});
}
class ErrorSearchState extends SearchStates{
  String error;
  ErrorSearchState({required this.error});
}
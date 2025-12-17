import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wallpaper_app/data/model/models.dart';
import 'package:wallpaper_app/repository/wallpaper_Repository.dart';
import 'package:wallpaper_app/screens/home/bloc/wallpaper_event.dart';
import 'package:wallpaper_app/screens/home/bloc/wallpaper_state.dart';
import 'package:wallpaper_app/utils/exception.dart';

class WallpaperBloc extends Bloc<WallpaperEvent,WallpaperState>{
  WallpaperRepository wallpaperRepository;
  WallpaperBloc({required this.wallpaperRepository}):super(InitiationWallpaperState()){
    on<GetWallpaper>((event, emit)async{
      emit(LoadingWallpaperState());
      try{
        var res = await wallpaperRepository.getTrendingWallpaper();
        var wallpaperModel = WallpaperDataModel.fromJson(res);
        emit(LoadedWallpaperState(mPhotoes: wallpaperModel.photos!));
      }on AppExceptions catch (e){
        emit(ErrorWallpaperState(error: e.toError()));
      }
      catch(e){
        emit(ErrorWallpaperState(error:e.toString()));
      }
    },);
  }
}
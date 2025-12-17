import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wallpaper_app/data/model/models.dart';
import 'package:wallpaper_app/repository/wallpaper_Repository.dart';
import 'package:wallpaper_app/screens/home/search%20page/search%20bloc/search_event.dart';
import 'package:wallpaper_app/screens/home/search%20page/search%20bloc/search_states.dart';

import '../../../../utils/exception.dart';

class SeachBloc extends Bloc<SearchEvent,SearchStates>{
  WallpaperRepository wallpaperRepository;
  SeachBloc({required this.wallpaperRepository}):super(InitiationSearchState()){
    on<getSearch>((event, emit)async{
      emit(LoadingSearchState());
      try{
        var res = await wallpaperRepository.getSearchWallPaper(event.query,mColor:event.color,mPage:event.page);
        var searWallPaper = WallpaperDataModel.fromJson(res);
        emit(LoadedSearchState(mPhotos:searWallPaper.photos!,totalWallpapers:searWallPaper.total_results!));
      }on AppExceptions catch (e){
        emit(ErrorSearchState(error: e.toError()));
      }catch(e){
        emit(ErrorSearchState(error: (e as AppExceptions).toError()));
      }
    },);
  }
}
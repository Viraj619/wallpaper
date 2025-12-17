
class SrcModel{
  String? landscape;
  String? large;
  String? large2x;
  String? medium;
  String? original;
  String? portrait;
  String? small;
  String? tiny;

  /// constructor
  SrcModel({this.landscape,this.large,this.large2x,this.medium,this.original,this.portrait,this.small,this.tiny});
  /// from Json
  factory SrcModel.fromJson(Map<String,dynamic>json)=>SrcModel(
    landscape: json['landscape'],
    large: json['large'],
    large2x: json['large2x'],
    medium: json['medium'],
    original: json['original'],
    portrait: json['portrait'],
    small: json['small'],
    tiny: json['tiny'],
  );
}

class PhotosModel{
  String? alt;
  String? avg_color;
  int? height;
  int? id;
  bool? liked;
  String? photographer;
  int? photographer_id;
  String? photographer_url;
  SrcModel? src;
  String?  url;
  int? width;
  ///constructor
  PhotosModel({this.alt,this.avg_color,this.height,this.id,this.liked,this.photographer,this.photographer_id,this.photographer_url,this.src,this.width,this.url});
  /// fromJson
  factory PhotosModel.fromJson(Map<String,dynamic>json)=>PhotosModel(
      alt: json['alt'],
      avg_color: json['avg_color'],
      height: json['height'],
      id: json['id'],
      liked: json['liked'],
      photographer: json['photographer'],
      photographer_id: json['photographer_id'],
      photographer_url: json['photographer_url'],
      src: SrcModel.fromJson(json['src']),
      url: json['url'],
      width: json['width']
  );
}

class WallpaperDataModel{
  String? next_page;
  int? page;
  int? per_page;
  List<PhotosModel>? photos;
  int? total_results;

  /// constructor
  WallpaperDataModel({this.next_page,this.page,this.per_page,this.photos,this.total_results});
  /// from Json
  factory WallpaperDataModel.fromJson(Map<String,dynamic>json){
    List<PhotosModel>mPhotos=[];
    for(Map<String,dynamic> eachPhoto in json['photos']){
      mPhotos.add(PhotosModel.fromJson(eachPhoto));
    }
    return WallpaperDataModel(
      next_page: json['next_page'],
      page: json['page'],
      per_page: json['per_page'],
      photos: mPhotos,
      total_results: json['total_results'],
    );
  }
}
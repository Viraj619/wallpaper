import 'dart:ui';

import '../repository/connectvity.dart';
class AppConstance{
  static late InternetChecker internetChecker;
 static  bool hasInternet = false;
  /// category
  static List<Map<String,dynamic>>listCategory=[
    {
      'title':"Abstrack",
      'img':"assets/image/abstrack.webp"
    },
    {
      'title':'Nature',
      'img':"assets/image/nature.webp"
    },
    {
      'title':'Animals',
      'img':"assets/image/animals.webp"
    },
    {
      'title':'Cars',
      'img':"assets/image/cars.webp"
    },
    {
      'title':'Weather',
      'img':"assets/image/weather.webp"
    },
    {
      'title':'Bikes',
      'img':"assets/image/bike.webp"
    },
    {
      'title':'Sport',
      'img':"assets/image/sport.webp"
    },
    {
      'title':'Lights',
      'img':"assets/image/light.webp"
    },
    {
      'title':'Tech Accessory',
      'img':"assets/image/tech.webp"
    },
    {
      'title':'Space',
      'img':"assets/image/space.webp"
    }
  ];
  static final String PEXES_API_KEY="5qjOyDt7J2CkgpEaAu4h1nG8juxSkln44QOZnVkqP7BAVF2E81XRxtnU";
  static const List<Map<String,dynamic>>mColors=[
    {
      'color': Color(0xfffdb7b9),
      'code': 'fdb7b9',
    },
    {
      'color':Color(0xff4264e0),
      'code':'4264e0',
    },
    {
      'color': Color(0xff6141e1),
      'code':'6141e1,'
    },
    {
      'color':Color(0xff60bfc1),
      'code':'60bfc1'
    },
    {
      'color': Color(0xff292929),
      'code':'292929'
    },
    {
      'color': Color(0xffff9b0b),
      'code':'ff9b0b'
    },
    {
      'color':Color(0xffb646ea),
      'code':'ffb646ea'
    }
  ];
}
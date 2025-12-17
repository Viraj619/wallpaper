import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../utils/exception.dart';

class ApiHelper{
  Future<dynamic> getWallpaper({required String url}) async{
    var res= await http.get(Uri.parse(url),headers:{"Authorization":"5qjOyDt7J2CkgpEaAu4h1nG8juxSkln44QOZnVkqP7BAVF2E81XRxtnU"});
    try {
      return returnResponse(res);
    }on SocketException catch (e){
      throw FetchException(mError:e.message);
    }
  }
  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:{
        var mData=jsonDecode(response.body);
        return mData;
      }
      case 400:
        throw BedRequestException(mError: response.body.toString());
      case 401:
      case 403:
        throw UnauthorisedException(mError:response.body.toString());
      case 500:
      default:
        throw FetchException(mError: "Error Occurred while communication with stateCode${response.statusCode.toString()}");
    }
  }
}
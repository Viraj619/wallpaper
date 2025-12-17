class AppExceptions implements Exception{
  String title,msg;
  AppExceptions({required this.title,required this.msg});
  String toError(){
    return '$title:,$msg';
  }
}

class FetchException extends AppExceptions{
  FetchException({required String mError}):super(title: "NetWork",msg: mError);
}
class BedRequestException extends AppExceptions{
  BedRequestException({required String mError}):super(title:"BedRequest",msg: mError);
}
class UnauthorisedException extends AppExceptions{
  UnauthorisedException({required String mError}):super(title: "Unauthorised",msg: mError);
}
class  InvalidException extends AppExceptions{
  InvalidException({required String mError}):super(title:"Invalid",msg: mError);
}
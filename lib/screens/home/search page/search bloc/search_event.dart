abstract class  SearchEvent {}

class getSearch extends SearchEvent{
  String query;
  String color;
  int page;
  getSearch({required this.query,required this.color,this.page=-1});
}
import 'package:readtick/model/user_request_model.dart';

abstract class HomeState {}

class HomeInitialState extends HomeState{}
class HomeLoadingState extends HomeState{}
class HomeSuccessState extends HomeState{
  List<UserReqModel>userList;
  HomeSuccessState(this.userList);
}
class HomeErrorState extends HomeState{
  String errorMassage;
  HomeErrorState(this.errorMassage);
}
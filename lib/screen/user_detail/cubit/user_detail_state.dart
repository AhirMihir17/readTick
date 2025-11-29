
import '../../../model/user_responce_model.dart';

abstract class UserDetailState {}

class UserDetailInitial extends UserDetailState {}

class UserDetailLoading extends UserDetailState {}

class UserDetailSuccess extends UserDetailState {
  final UserDetailResponceModel user;
  UserDetailSuccess(this.user);
}

class UserDetailError extends UserDetailState {
  final String errorMessage;
  UserDetailError(this.errorMessage);
}
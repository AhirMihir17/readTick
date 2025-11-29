import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:readtick/screen/user_detail/cubit/user_detail_state.dart';

import '../../../model/user_responce_model.dart';
import '../../../network_helper/network_helper.dart';
import '../../../style/string.dart';

class UserDetailCubit extends Cubit<UserDetailState> {
  UserDetailCubit() : super(UserDetailInitial());

  static UserDetailCubit get(BuildContext context) => BlocProvider.of(context);

  Future<void> getUserData(int? id) async {
    if (id == null) {
      emit(UserDetailError("Invalid user ID"));
      return;
    }

    try {
      emit(UserDetailLoading());

      final jsonData = await ApiService.instance
          .getRequest("https://jsonplaceholder.typicode.com/posts/$id");

      final user = UserDetailResponceModel.fromJson(jsonData);

      emit(UserDetailSuccess(user));
    } catch (e) {
      emit(UserDetailError("Something went wrong: $e"));
    }
  }
}
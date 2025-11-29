  import 'dart:convert';
  import 'dart:math';

  import 'package:flutter/cupertino.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  import 'package:readtick/model/user_request_model.dart';
  import 'package:readtick/network_helper/network_helper.dart';
  import 'package:readtick/screen/home_screen/cubit/home_state.dart';
  import 'package:shared_preferences/shared_preferences.dart';

import '../../../style/string.dart';

  class HomeCubit extends Cubit<HomeState>{
    HomeCubit():super(HomeInitialState());

    static HomeCubit get(BuildContext context)=>BlocProvider.of(context);

    List<UserReqModel>userList=[];
    final Map<int, int> randomTimers = {};

    int getRandomTimer(int index) {
      if (randomTimers.containsKey(index)) return randomTimers[index]!;
      final durations = [10, 15, 20, 25, 30];
      final randomValue = durations[Random().nextInt(durations.length)];
      randomTimers[index] = randomValue;
      return randomValue;
    }

    Future<void> getUser() async {
      try {
        emit(HomeLoadingState());

        final data = await ApiService.instance
            .getRequest("https://jsonplaceholder.typicode.com/posts");

        if (data is List) {
          userList = data.asMap().entries.map((entry) {
            final index = entry.key;
            final json = entry.value;

            final user = UserReqModel.fromJson(json);
            user.remainingTime = getRandomTimer(index);
            return user;
          }).toList();

          emit(HomeSuccessState(userList));
        } else {
          emit(HomeErrorState("Invalid Api Response"));
        }
      } catch (e) {
        emit(HomeErrorState(e.toString()));
      }
    }

    void markAsRead(int index)async {
      userList[index].isRead=true;
      emit(HomeSuccessState(userList));
      await saveUser();
    }

    Future<void> saveUser()async{
      final prefs=await SharedPreferences.getInstance();
      final jasonData=userList.map((e) => jsonEncode(e.toJson())).toList();
      await prefs.setStringList('users', jasonData);
    }

    Future<void>loadUser()async{
      final prefs=await SharedPreferences.getInstance();
      final getdata=prefs.getStringList("users");
      if(getdata !=null && getdata.isNotEmpty){
        userList=getdata.map((e) => UserReqModel.fromJson(jsonDecode(e)),).toList();
        emit(HomeSuccessState(userList));
      }
    }
  }
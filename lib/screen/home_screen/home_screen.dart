import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readtick/model/user_request_model.dart';
import 'package:readtick/screen/home_screen/cubit/home_cubit.dart';
import 'package:readtick/screen/home_screen/cubit/home_state.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../common_widget/text_widget.dart';
import '../../style/app_style.dart';
import '../../style/color.dart';
import '../../style/string.dart';
import '../user_detail/user_detail.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeCubit homeCubit = HomeCubit.get(context);
  final Map<int, Timer> timers = {};

  @override
  void initState() {
    super.initState();
    homeCubit.getUser();
    homeCubit.loadUser();
  }

  void startTimer(int index) {
    if (timers.containsKey(index)) return;

    timers[index] = Timer.periodic(const Duration(seconds: 10), (timer) {
      final user = homeCubit.userList[index];
      if (user.remainingTime <= 0) {
        timer.cancel();
      } else {
        setState(() {
          user.remainingTime--;
        });
      }
    });
  }

  void pauseTimer(int index) {
    timers[index]?.cancel();
    timers.remove(index);
  }

  @override
  void dispose() {
    for (var timer in timers.values) {
      timer.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorWhite,
      appBar: AppBar(
        backgroundColor: colorWhite,
        elevation: 1,
        centerTitle: true,
        title: TextWidget(
            text: strUsrList,
            textStyle: AppStyle.text700
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          else if (state is HomeSuccessState) {
            final List<UserReqModel> users = state.userList;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return VisibilityDetector(
                  key: Key('user_$index'),
                  onVisibilityChanged: (info) {
                    if (info.visibleFraction > 0) {
                      startTimer(index);
                    } else {
                      pauseTimer(index);
                    }
                  },
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      homeCubit.markAsRead(index);
                      pauseTimer(index);
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => UserDetailScreen(id: user.id!),))
                          .then((_) {
                        startTimer(index);
                      });
                    },
                    child:customeCard(user,index),
                  ),
                );
              },
            );
          }
          else if (state is HomeErrorState) {
            return Center(
              child: Text(
                state.errorMassage,
                style: TextStyle(color: Colors.red, fontSize: 14.sp),
              ),
            );
          }
          else {
            return const SizedBox();
          }
        },
      ),
    );
  }
  Widget customeCard(UserReqModel userModel,int index){
    return Card(
      elevation: 1,
      color: userModel.isRead
          ? colorWhite
          : colorOrange,
      margin: EdgeInsets.symmetric(
          horizontal: 12.w, vertical: 6.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w, vertical: 8.h),
        leading: TextWidget(
          text: "${userModel.id}",
          textStyle: AppStyle.text700,
        ),
        title: TextWidget(
            text:userModel.title ?? strNoTitle,
            textStyle:AppStyle.text600
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.timer, color: Colors.orange),
            SizedBox(width: 4.w),
            TextWidget(
                text:"${userModel.remainingTime}s",
                textStyle: AppStyle.text600
            ),
          ],
        ),
      ),
    );
  }
}
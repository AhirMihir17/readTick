import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readtick/style/app_style.dart';
import '../../common_widget/text_widget.dart';
import '../../model/user_responce_model.dart';
import '../../style/color.dart';
import '../../style/string.dart';
import 'cubit/user_detail_cubit.dart';
import 'cubit/user_detail_state.dart';

class UserDetailScreen extends StatefulWidget {
  final int id;

  const UserDetailScreen({super.key, required this.id});

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  late final UserDetailCubit userDetailCubit = UserDetailCubit.get(context);

  @override
  void initState() {
    super.initState();
    userDetailCubit.getUserData(widget.id);
    print("Get ID ------->${widget.id}");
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
            text: strUsrDetailList,
        ),
      ),
      body: BlocBuilder<UserDetailCubit, UserDetailState>(
        builder: (context, state) {
          if (state is UserDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          else if (state is UserDetailSuccess) {
            final UserDetailResponceModel usersDetail = state.user;
            return customeCard(usersDetail);
          }

          else if (state is UserDetailError) {
            return Center(
              child: TextWidget(
                text:state.errorMessage,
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

  Widget customeCard(UserDetailResponceModel userDetailModel){
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Card(
        color: const Color(0xFFFFF3E0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 2,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget(
                  text:"User ID: ${userDetailModel.id}",
              ),
              SizedBox(height: 10.h),
              TextWidget(
                text:userDetailModel.title ?? strNoTitle,
                textStyle: AppStyle.text500,
              ),
              SizedBox(height: 10.h),
              TextWidget(
                text:userDetailModel.body ?? strNoDetail,
                textStyle:AppStyle.text400
                ),
            ],
          ),
        ),
      ),
    );
  }
}
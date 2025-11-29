import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readtick/screen/home_screen/cubit/home_cubit.dart';
import 'package:readtick/screen/home_screen/home_screen.dart';
import 'package:readtick/screen/user_detail/cubit/user_detail_cubit.dart';

void main() {
  runApp(const MyApp());
  ScreenUtil.ensureScreenSize();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create:(_) => HomeCubit(),),
          BlocProvider(create:(_) => UserDetailCubit(),),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home:const HomeScreen(),
        ),
      ),
    );
  }
}


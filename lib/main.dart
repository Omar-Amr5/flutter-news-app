import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/features/Bookmark/cubit/bookmark_cubit.dart';
import 'package:newsapp/features/Weather/cubit/weather_cubit.dart';
import 'features/Splash/views/splashView.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => WeatherCubit()..fetchWeather('Cairo'),
            ),
            BlocProvider(
              create: (context) => BookmarkCubit(),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            home: const SplashView(),
          ),
        );
      },
    );
  }
}
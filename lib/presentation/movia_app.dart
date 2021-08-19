import 'package:flutter/material.dart';
import 'package:flutter_movie_app/presentation/journeys/home/home_screen.dart';
import 'package:flutter_movie_app/presentation/themes/theme_color.dart';
import 'package:flutter_movie_app/presentation/themes/theme_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MovieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690),
      builder: () => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Movie App',
        theme: ThemeData(
          primaryColor: AppColor.vulcan,
          accentColor: AppColor.royalBlue,
          scaffoldBackgroundColor: AppColor.vulcan,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          textTheme: ThemeText.getTextTheme(),
          appBarTheme: const AppBarTheme(elevation: 0),
        ),
        home: HomeScreen(),
      ),
    );
  }
}

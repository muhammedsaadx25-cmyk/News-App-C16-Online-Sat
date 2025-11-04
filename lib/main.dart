import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsly_app_online_sat/config/theme/theme_manager.dart';
import 'package:newsly_app_online_sat/core/routes_manager.dart';

void main(){
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(393, 852),
      minTextAdapt: true,
      splitScreenMode:  true,
      builder: (context, child)=>MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: RoutesManager.splash,
        routes:RoutesManager.router ,
        theme: ThemeManager.light,
        darkTheme:ThemeManager.dark ,
        themeMode: ThemeMode.dark,
        locale: Locale("en"),
        supportedLocales: [Locale("en"),Locale("ar")],
      ),
    );
  }
}

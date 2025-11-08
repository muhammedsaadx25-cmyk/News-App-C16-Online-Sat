import 'package:flutter/material.dart';
import 'package:newsly_app_online_sat/features/home/categories/categories_view.dart';
import 'package:newsly_app_online_sat/features/home/home_drawer/home_drawer.dart';
import 'package:newsly_app_online_sat/features/home/sources/sources_view.dart';
import 'package:newsly_app_online_sat/providers/home_provider.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    var homeProvider = Provider.of<HomeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(homeProvider.title),
      ),
      drawer: HomeDrawer(),

      body: homeProvider.homeView,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:newsly_app_online_sat/features/home/categories/categories_view.dart';
import 'package:newsly_app_online_sat/features/home/home_drawer/home_drawer.dart';
import 'package:newsly_app_online_sat/features/home/sources/sources_view.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      drawer: HomeDrawer(),

      body: SourcesView() ,
    );
  }
}

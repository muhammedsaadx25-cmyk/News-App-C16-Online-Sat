import 'package:flutter/material.dart';
import 'package:newsly_app_online_sat/features/home/categories/categories_view.dart';
import 'package:newsly_app_online_sat/features/home/sources/sources_view.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';

class HomeProvider extends ChangeNotifier{
  Widget homeView = CategoriesView();
  String title = "Home";


  void gotoSourcesView(CategoryModel category){
    homeView = SourcesView(category: category,);
    title = category.title;
    notifyListeners();
  }

  void goToCategoriesView(){
    homeView = CategoriesView();
    notifyListeners();
  }
}
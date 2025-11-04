import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsly_app_online_sat/features/home/categories/category_item.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  REdgeInsets.all(8.0),
      child: Column(
        children: [
          Text("Good Morning\nHere is Some News For You", style: Theme.of(context).textTheme.titleMedium,),
          SizedBox(height: 16.h,),
          Expanded(
            child: ListView.separated(
                itemBuilder: (context, index)=> CategoryItem(category: CategoryModel.categories[index]),
                separatorBuilder: (context, index)=> SizedBox(height: 16.h,),
                itemCount: CategoryModel.categories.length),
          )
        ],
      ),
    );
  }
}

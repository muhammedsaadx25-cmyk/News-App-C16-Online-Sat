import 'package:flutter/material.dart';
import 'package:newsly_app_online_sat/data/api/api_service.dart';
import 'package:newsly_app_online_sat/data/api/models/sources_response/Source.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';
import 'package:newsly_app_online_sat/repositories/sources_repository.dart';

class SourcesViewModel extends ChangeNotifier{
  SourcesRepository sourcesRepository;
  SourcesViewModel({required this.sourcesRepository});
  List<Source> sources = [];
  bool isLoading = false;
  String ? errorMessage;
  Future<void> loadSources(CategoryModel category)async{
    isLoading  = true;
    notifyListeners();
   var result = await sourcesRepository.getSources(category);

   isLoading = false;
   notifyListeners();
   result.fold((message){
    errorMessage = message;

  }, (sourcesList){
    sources = sourcesList;
  });
   notifyListeners();
  }

}


/// solid
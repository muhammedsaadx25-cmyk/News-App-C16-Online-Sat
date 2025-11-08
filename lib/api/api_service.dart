import 'dart:convert';

import 'package:newsly_app_online_sat/api/models/sources_response/SourcesResponse.dart';
import 'package:newsly_app_online_sat/core/resources/costant_manager.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';
import 'package:http/http.dart' as http;

class ApiService{

  static Future<SourcesResponse>getSources(CategoryModel category)async{
    Uri url = Uri.https(ApiConstant.baseUrl, ApiConstant.sourcesEndPoint,{
      "apiKey":ApiConstant.apiKey,
      "category":category.id,

    });
    
   var serverResponse = await http.get(url);
 var json =  jsonDecode( serverResponse.body);
 return SourcesResponse.fromJson(json);

  }
}
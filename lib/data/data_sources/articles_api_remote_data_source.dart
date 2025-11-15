import 'package:dartz/dartz.dart';
import 'package:newsly_app_online_sat/data/api/api_service.dart';
import 'package:newsly_app_online_sat/data/api/models/articles_response/Article.dart';
import 'package:newsly_app_online_sat/data/api/models/sources_response/Source.dart';
import 'package:newsly_app_online_sat/data/data_sources/articles_remote_data_source.dart';

class ArticlesApiRemoteDataSource implements ArticlesRemoteDataSource{


  ApiService apiService;
  ArticlesApiRemoteDataSource({required this.apiService});
  @override
  Future<Either<String, List<Article>>> getArticles(Source source) {
   return apiService.getArticles(source);
  }

}
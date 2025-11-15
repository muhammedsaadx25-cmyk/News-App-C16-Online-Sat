import 'package:dartz/dartz.dart';
import 'package:newsly_app_online_sat/data/api/models/articles_response/Article.dart';
import 'package:newsly_app_online_sat/data/api/models/sources_response/Source.dart';

abstract class ArticlesRemoteDataSource{
  Future<Either<String, List<Article>>> getArticles(Source source);
}







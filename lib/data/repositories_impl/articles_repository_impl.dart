import 'package:dartz/dartz.dart';
import 'package:newsly_app_online_sat/data/api/models/articles_response/Article.dart';
import 'package:newsly_app_online_sat/data/api/models/sources_response/Source.dart';
import 'package:newsly_app_online_sat/data/data_sources/articles_remote_data_source.dart';
import 'package:newsly_app_online_sat/repositories/articles_repository.dart';

class ArticlesRepositoryImpl implements ArticlesRepository{

 ArticlesRemoteDataSource datasource;
 ArticlesRepositoryImpl({required this.datasource});
  @override
  Future<Either<String, List<Article>>> getArticles(Source source) {
   return datasource.getArticles(source);
  }

}
import 'package:dartz/dartz.dart';
import 'package:newsly_app_online_sat/data/api/models/sources_response/Source.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';

abstract class SourcesRemoteDataSource{
  Future<Either<String, List<Source>>> getSources(CategoryModel category);
}
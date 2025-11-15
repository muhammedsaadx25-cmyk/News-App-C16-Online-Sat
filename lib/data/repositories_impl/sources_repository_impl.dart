import 'package:dartz/dartz.dart';
import 'package:newsly_app_online_sat/data/api/api_service.dart';
import 'package:newsly_app_online_sat/data/api/models/sources_response/Source.dart';
import 'package:newsly_app_online_sat/data/data_sources/sources_api_remote_data_source.dart';
import 'package:newsly_app_online_sat/data/data_sources/sources_remote_data_source.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';
import 'package:newsly_app_online_sat/repositories/sources_repository.dart';

class SourcesRepositoryImpl implements SourcesRepository{
 late SourcesRemoteDataSource dataSource;

 SourcesRepositoryImpl({required this.dataSource});

  @override
  Future<Either<String, List<Source>>> getSources(CategoryModel category) {
    return dataSource.getSources(category);
  }

}
import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/errors/app_errors.dart';
import 'package:first_flutter_application/features/animes/data/models/anime_model.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';

class AnimesRemoteDatasource {
  final Dio dio;

  AnimesRemoteDatasource({required this.dio});

  Future<List<AnimeModel>> getAnimes(AnimeFilters? filters) async {
    try {
      final queryParams = {
        'sfw': 'true',
        ...?filters?.toQueryParams(),
      };
      final response = await dio.get(
        'anime',
        queryParameters: queryParams,
      );
      final List<dynamic> data = response.data['data'];
      return data.map((anime) => AnimeModel.fromJson(anime)).toList();
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }

  Future<List<AnimeModel>> getAnimesSeasons(AnimeSeasonFilters filters) async {
    try {
      final queryParams = {
        'sfw': 'true',
        ...filters.toQueryParams(),
      };
      final response = await dio.get(
        '/seasons/${filters.year}/${filters.season.value}',
        queryParameters: queryParams,
      );
      final List<dynamic> data = response.data['data'];
      return data.map((anime) => AnimeModel.fromJson(anime)).toList();
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }
}
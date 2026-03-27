import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/errors/app_errors.dart';
import 'package:first_flutter_application/features/animes/data/models/animes_response_model.dart';
import 'package:first_flutter_application/features/animes/data/models/character_model.dart';
import 'package:first_flutter_application/features/animes/data/models/episode_model.dart';
import 'package:first_flutter_application/features/animes/data/models/picture_model.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_filters.dart';

class AnimesRemoteDatasource {
  final Dio dio;

  AnimesRemoteDatasource({required this.dio});

  Future<AnimesResponseModel> getAnimes(AnimeFilters? filters) async {
    try {
      final queryParams = {
        'sfw': 'true',
        'limit': 25,
        ...?filters?.toQueryParams(),
      };
      final response = await dio.get(
        'anime',
        queryParameters: queryParams,
      );
      return AnimesResponseModel.fromJson(response.data);
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }

  Future<AnimesResponseModel> getAnimesSeasons(AnimeSeasonFilters filters) async {
    try {
      final queryParams = {
        'sfw': 'true',
        'limit': 25,
        ...filters.toQueryParams(),
      };
      final response = await dio.get(
        '/seasons/${filters.year}/${filters.season.value}',
        queryParameters: queryParams,
      );
      return AnimesResponseModel.fromJson(response.data);
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }

  Future<List<CharacterModel>> getAnimesCharacters(int id) async {
    try {
      final response = await dio.get(
        '/anime/$id/characters',
      );
      return (response.data['data'] as List).map((e) => CharacterModel.fromJson(e)).toList();
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }

  Future<List<EpisodeModel>> getAnimesEpisodes(int id) async {
    try {
      final response = await dio.get(
        '/anime/$id/episodes',
      );
      return (response.data['data'] as List).map((e) => EpisodeModel.fromJson(e)).toList();
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }

  Future<List<PictureModel>> getAnimesPictures(int id) async {
    try {
      final response = await dio.get(
        '/anime/$id/pictures',
      );
      return (response.data['data'] as List).map((e) => PictureModel.fromJson(e)).toList();
    } catch (e) {
      if (e is DioException && e.error is AppError) {
        throw e.error as AppError;
      } else {
        throw UnknownError('Erro inesperado ao processar dados', originalError: e);
      }
    }
  }
}
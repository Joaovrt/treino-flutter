import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/api/api_client.dart';
import 'package:first_flutter_application/features/animes/data/datasources/animes_remote_datasource.dart';
import 'package:first_flutter_application/features/animes/data/repositories/animes_repository_impl.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_characters_usecase.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_episodes_usecase.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_pictures.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_seasons_usecase.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_seasons_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/characters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/episodes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/pictures_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup(){
  getIt.registerSingleton<ApiClient>(ApiClient());
  getIt.registerSingleton<Dio>(getIt<ApiClient>().getDio());
  getIt.registerLazySingleton<AnimesRemoteDatasource>(()=> AnimesRemoteDatasource(dio: getIt<Dio>()));
  getIt.registerLazySingleton<AnimesRepository>(()=> AnimesRepositoryImpl(remoteDatasource: getIt<AnimesRemoteDatasource>()));
  getIt.registerLazySingleton<GetAnimesUseCase>(()=> GetAnimesUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerLazySingleton<GetAnimesSeasonsUseCase>(()=> GetAnimesSeasonsUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerLazySingleton<GetAnimesCharactersUseCase>(()=> GetAnimesCharactersUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerLazySingleton<GetAnimesEpisodesUseCase>(()=> GetAnimesEpisodesUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerLazySingleton<GetAnimesPicturesUseCase>(()=> GetAnimesPicturesUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerFactory<AnimesCubit>(() => AnimesCubit(getAnimesUseCase: getIt<GetAnimesUseCase>()));
  getIt.registerFactory<AnimesSeasonsCubit>(() => AnimesSeasonsCubit(getAnimesSeasonsUseCase: getIt<GetAnimesSeasonsUseCase>()));
  getIt.registerFactory<CharactersCubit>(() => CharactersCubit(getAnimesCharactersUseCase: getIt<GetAnimesCharactersUseCase>()));
  getIt.registerFactory<EpisodesCubit>(() => EpisodesCubit(getAnimesEpisodesUseCase: getIt<GetAnimesEpisodesUseCase>()));
  getIt.registerFactory<PicturesCubit>(() => PicturesCubit(getAnimesPicturesUseCase: getIt<GetAnimesPicturesUseCase>()));
}
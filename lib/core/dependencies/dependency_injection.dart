import 'package:dio/dio.dart';
import 'package:first_flutter_application/core/api/api_client.dart';
import 'package:first_flutter_application/features/animes/data/datasources/animes_remote_datasource.dart';
import 'package:first_flutter_application/features/animes/data/repositories/animes_repository_impl.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_seasons_usecase.dart';
import 'package:first_flutter_application/features/animes/domain/usecases/get_animes_usecase.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/animes_catalog_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/seasons_animes_catalog_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/seasons_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/trending_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/top_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/popular_animes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/upcoming_animes_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup(){
  getIt.registerSingleton<ApiClient>(ApiClient());
  getIt.registerSingleton<Dio>(getIt<ApiClient>().getDio());
  getIt.registerLazySingleton<AnimesRemoteDatasource>(()=> AnimesRemoteDatasource(dio: getIt<Dio>()));
  getIt.registerLazySingleton<AnimesRepository>(()=> AnimesRepositoryImpl(remoteDatasource: getIt<AnimesRemoteDatasource>()));
  getIt.registerLazySingleton<GetAnimesUseCase>(()=> GetAnimesUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerLazySingleton<GetAnimesSeasonsUseCase>(()=> GetAnimesSeasonsUseCase(repository: getIt<AnimesRepository>()));
  getIt.registerFactory<TrendingAnimesCubit>(() => TrendingAnimesCubit(getAnimesUseCase: getIt<GetAnimesUseCase>()));
  getIt.registerFactory<TopAnimesCubit>(() => TopAnimesCubit(getAnimesUseCase: getIt<GetAnimesUseCase>()));
  getIt.registerFactory<PopularAnimesCubit>(() => PopularAnimesCubit(getAnimesUseCase: getIt<GetAnimesUseCase>()));
  getIt.registerFactory<UpcomingAnimesCubit>(() => UpcomingAnimesCubit(getAnimesUseCase: getIt<GetAnimesUseCase>()));
  getIt.registerFactory<SeasonsAnimesCubit>(() => SeasonsAnimesCubit(getAnimesSeasonsUseCase: getIt<GetAnimesSeasonsUseCase>()));
  getIt.registerFactory<AnimesCatalogCubit>(() => AnimesCatalogCubit(getAnimesUseCase: getIt<GetAnimesUseCase>()));
  getIt.registerFactory<SeasonsAnimesCatalogCubit>(() => SeasonsAnimesCatalogCubit(getAnimesSeasonsUseCase: getIt<GetAnimesSeasonsUseCase>()));
}
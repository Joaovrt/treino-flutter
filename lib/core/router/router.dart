import 'package:go_router/go_router.dart';
import 'package:first_flutter_application/features/animes/presentation/views/animes_page.dart';
import 'package:first_flutter_application/features/animes/presentation/views/animes_catalog_page.dart';
import 'package:first_flutter_application/features/animes/presentation/views/animes_seasons_catalog_page.dart';
import 'package:first_flutter_application/features/animes/presentation/views/animes_details_page.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/user/presentation/views/login_page.dart';
import 'package:first_flutter_application/features/user/presentation/views/register_page.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AnimesPage(),
    ),
    GoRoute(
      path: '/catalog/:type',
      builder: (context, state) => AnimesCatalogPage(type: state.pathParameters['type']!),
    ),
    GoRoute(
      path: '/seasons-catalog',
      builder: (context, state) => const AnimesSeasonsCatalogPage(),
    ),
    GoRoute(
      path: '/anime-details',
      builder: (context, state) => AnimesDetailsPage(anime: state.extra as AnimeEntity),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
  ],
);

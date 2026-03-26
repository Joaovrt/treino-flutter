import 'package:go_router/go_router.dart';
import 'package:first_flutter_application/features/animes/presentation/views/animes_page.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AnimesPage(),
    ),
  ],
);

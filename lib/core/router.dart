import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jects/features/authentication/logic/auth_provider.dart';
import 'package:jects/features/authentication/views/auth_screen.dart';
import 'package:jects/features/projects/views/home_screen.dart';
import 'package:jects/features/projects/views/project_screen.dart';
import 'package:jects/features/projects/views/update_project_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider.notifier);

  return GoRouter(
    refreshListenable: authState,
    initialLocation: '/',
    redirect: (context, state) {
      if (authState.checkAuth() && state.uri.path == '/') {
        return '/home';
      } else if (!authState.checkAuth() && state.uri.path != '/') {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const AuthScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/home/:projectId',
        builder: (context, state) =>
            ProjectScreen(projectId: state.pathParameters['projectId'] ?? ''),
      ),
      GoRoute(
        path: '/home/:projectId/update',
        builder: (context, state) => UpdateProjectScreen(
          projectId: state.pathParameters['projectId'] ?? '',
        ),
      ),
    ],
  );
});

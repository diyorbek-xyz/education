import 'package:education/features/tasks/presentation/pages/users_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => UsersPage()),
    GoRoute(path: "/tasks", builder: (context, state) => UsersPage()),
  ],
);

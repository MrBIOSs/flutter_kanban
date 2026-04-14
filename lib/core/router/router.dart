import 'package:go_router/go_router.dart';
import 'package:web_kanban/features/kanban/view/kanban_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (_, _) => const NoTransitionPage(
        child: KanbanScreen(),
      ),
    ),
  ],
);
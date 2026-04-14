import 'package:flutter/material.dart';

import 'package:web_kanban/core/router/router.dart';
import 'package:web_kanban/core/theme/app_theme.dart';

class KanbanApp extends StatelessWidget {
  const KanbanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Kanban',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: appRouter,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: .noScaling,
            viewPadding: const .all(0),
          ),
          child: child!,
        );
      },
    );
  }
}
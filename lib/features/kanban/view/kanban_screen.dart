import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:web_kanban/features/kanban/view/notifier/kanban_notifier.dart';
import 'package:web_kanban/features/kanban/view/widgets/kanban_board.dart';
import 'package:web_kanban/core/widgets/widgets.dart';

class KanbanScreen extends StatelessWidget {
  const KanbanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<KanbanNotifier>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kanban', style: TextStyle(fontWeight: .w600)),
        actions: [
          IconButton(
            tooltip: 'Обновить данные',
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<KanbanNotifier>().loadTasks(),
          ),
        ],
      ),
      body: switch (notifier.state) {
        Initial() || Loading() => LoadingShimmer.forGrid(count: 6),
        Error(:final message) => ErrorBanner(
          message: message,
          onRetry: () => context.read<KanbanNotifier>().loadTasks(),
        ),
        Success() => const KanbanBoard(),
      },
    );
  }
}
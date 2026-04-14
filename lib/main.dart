import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:web_kanban/core/network/api_client.dart';
import 'package:web_kanban/features/kanban/data/datasources/api_service.dart';
import 'package:web_kanban/features/kanban/data/repositories/task_repository.dart';
import 'package:web_kanban/features/kanban/logic/usecases/usecases.dart';
import 'package:web_kanban/features/kanban/view/notifier/kanban_notifier.dart';
import 'package:web_kanban/app.dart';

void main() {
  final apiClient = ApiClient();
  final apiService = ApiService(apiClient.dio);
  final repository = TaskRepository(apiService);

  final fetchTasksCase = FetchTasksCase(repository);
  final updatePositionCase = UpdateTaskPositionCase(repository);

  final notifier = KanbanNotifier(
    fetchTasksCase: fetchTasksCase,
    updateTaskPositionCase: updatePositionCase,
  );

  runApp(
    ChangeNotifierProvider<KanbanNotifier>.value(
      value: notifier,
      child: const KanbanApp(),
    ),
  );
}
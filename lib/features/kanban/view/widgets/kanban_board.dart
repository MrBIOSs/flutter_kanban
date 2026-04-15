import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';

import 'package:web_kanban/features/kanban/view/notifier/kanban_notifier.dart';
import 'package:web_kanban/features/kanban/view/widgets/widgets.dart';
import 'package:web_kanban/core/theme/app_theme.dart';

class KanbanBoard extends StatelessWidget {
  const KanbanBoard({super.key});

  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<KanbanNotifier>();
    final columns = notifier.columns.entries
        .map((e) => (id: e.key, tasks: e.value))
        .toList(growable: false);

    if (columns.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: .min,
          children: [
            Icon(Icons.inbox_outlined, size: 48, color: AppTheme.textDisabled),
            SizedBox(height: 16),
            Text('Нет задач за выбранный период', style: TextStyle(color: AppTheme.textSecondary)),
          ],
        ),
      );
    }

    return DragAndDropLists(
      axis: Axis.horizontal,
      itemDragOnLongPress: false,
      listDragOnLongPress: false,
      listWidth: 300,
      itemDivider: const SizedBox(height: 8),
      listDivider: const SizedBox(width: 16),
      listPadding: const .symmetric(horizontal: 16, vertical: 24),
      itemDecorationWhileDragging: BoxDecoration(
        color: AppTheme.cardBackground.withValues(alpha: 0.95),
        borderRadius: .circular(12),
        border: .all(color: AppTheme.primary, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      children: columns.map((col) {
        return DragAndDropList(
          key: ValueKey(col.id),
          canDrag: false,
          header: KanbanColumnHeader(columnId: col.id, taskCount: col.tasks.length),
          children: col.tasks.map((task) => DragAndDropItem(
            key: ValueKey(task.id),
            feedbackWidget: SizedBox(
              width: 300,
              child: KanbanCard(task: task, isDraggable: true),
            ),
            child: KanbanCard(task: task),
          )).toList(growable: false),
        );
      }).toList(growable: false),
      onItemReorder: (oldItemIndex, oldListIndex, newItemIndex, newListIndex) {
        if (oldListIndex >= columns.length || newListIndex >= columns.length) return;
        if (oldItemIndex >= columns[oldListIndex].tasks.length) return;

        final sourceColumn = columns[oldListIndex];
        final targetColumn = columns[newListIndex];
        final task = sourceColumn.tasks[oldItemIndex];
        final newOrder = newItemIndex;

        context.read<KanbanNotifier>().moveTask(
          taskId: task.id,
          newParentId: int.tryParse(targetColumn.id) ?? 0,
          newOrder: newOrder,
        );
      },
      onListReorder: (_, _) {},
    );
  }
}
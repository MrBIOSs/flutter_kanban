import 'package:flutter/material.dart';
import 'package:web_kanban/features/kanban/logic/entities/task.dart';
import 'package:web_kanban/core/theme/app_theme.dart';

class KanbanCard extends StatelessWidget {
  const KanbanCard({
    super.key,
    required this.task,
    this.isDraggable = false
  });

  final Task task;
  final bool isDraggable;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return MouseRegion(
      cursor: isDraggable ? SystemMouseCursors.grabbing : SystemMouseCursors.grab,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardBackground,
          borderRadius: .circular(8),
          border: .all(color: AppTheme.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const .all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              task.name,
              style: textTheme.bodyMedium?.copyWith(fontWeight: .w500),
              maxLines: 3,
              overflow: .ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.tag, size: 12, color: AppTheme.textDisabled),
                const SizedBox(width: 4),
                Text(
                  'ID: ${task.id}',
                  style: textTheme.labelMedium,
                ),
                const Spacer(),
                Container(
                  padding: const .symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppTheme.border,
                    borderRadius: .circular(4),
                  ),
                  child: Text(
                    'Order: ${task.order}',
                    style: textTheme.labelMedium?.copyWith(
                        color: AppTheme.textSecondary, fontWeight: .w500
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
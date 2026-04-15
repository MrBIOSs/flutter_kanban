import 'package:flutter/material.dart';
import 'package:web_kanban/core/theme/app_theme.dart';

class KanbanColumnHeader extends StatelessWidget {
  const KanbanColumnHeader({
    super.key,
    required this.columnId,
    required this.taskCount,
  });

  final String columnId;
  final int taskCount;

  @override
  Widget build(BuildContext context) {
    final displayName = _formatColumnId(columnId);

    return Container(
      padding: const .symmetric(horizontal: 12, vertical: 10),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: .vertical(top: .circular(12)),
        border: Border(
          bottom: BorderSide(color: AppTheme.border),
        ),
      ),
      child: Row(
        children: [
          Text(
            displayName,
            style: AppTheme.getColumnTitleStyle(isActive: true),
            overflow: .ellipsis,
          ),
          const SizedBox(width: 8),
          Container(
            padding: const .symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.15),
              borderRadius: .circular(4),
            ),
            child: Text(
              '$taskCount',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.primary, fontWeight: .w600
              ),
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 18),
            tooltip: 'Добавить задачу',
            style: IconButton.styleFrom(
              padding: .zero,
              foregroundColor: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  String _formatColumnId(String id) => 'Папка #$id';
}
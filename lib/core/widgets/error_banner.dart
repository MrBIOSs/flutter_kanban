import 'package:flutter/material.dart';
import 'package:web_kanban/core/theme/app_theme.dart';

class ErrorBanner extends StatelessWidget {
  const ErrorBanner({
    super.key,
    required this.message,
    this.onRetry,
    this.showRetry = true,
    this.autoHideDuration,
  });

  factory ErrorBanner.autoHide({
    required String message,
    VoidCallback? onRetry,
    Duration duration = const Duration(seconds: 5),
  }) {
    return ErrorBanner(
      message: message,
      onRetry: onRetry,
      autoHideDuration: duration,
    );
  }

  final String message;
  final VoidCallback? onRetry;
  final bool showRetry;
  final Duration? autoHideDuration;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const .all(16),
      padding: const .symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: .circular(12),
        border: .all(color: AppTheme.error, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          const Icon(Icons.error_outline, color: AppTheme.error, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary
              ),
              semanticsLabel: 'Ошибка: $message',
            ),
          ),
          if (showRetry && onRetry != null) ...[
            const SizedBox(width: 16),
            TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Повторить'),
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.textPrimary,
                padding: const .symmetric(horizontal: 12, vertical: 8),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

extension ErrorBannerExtension on ScaffoldMessengerState {
  void showErrorBanner({
    required String message,
    VoidCallback? onRetry,
    Duration duration = const Duration(seconds: 4),
  }) {
    showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: .circular(12)),
        action: onRetry != null
            ? SnackBarAction(
          label: 'Повторить',
          textColor: AppTheme.primary,
          onPressed: onRetry,
        )
            : null,
        duration: duration,
      ),
    );
  }
}
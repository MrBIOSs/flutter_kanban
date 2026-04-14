class Validators {
  Validators._();

  static const int maxTaskNameLength = 200;
  static const int minTaskNameLength = 1;
  static const int maxOrderValue = 9999;
  static const int minOrderValue = 0;

  static String? validateTaskName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Название задачи не может быть пустым';
    }
    if (name.length < minTaskNameLength) {
      return 'Название слишком короткое';
    }
    if (name.length > maxTaskNameLength) {
      return 'Название не должно превышать $maxTaskNameLength символов';
    }
    if (name.contains(RegExp(r'[\x00-\x1F\x7F]'))) {
      return 'Название содержит недопустимые символы';
    }
    return null;
  }

  static String? validateOrder(int? order) {
    if (order == null) {
      return 'Порядковый номер не указан';
    }
    if (order < minOrderValue || order > maxOrderValue) {
      return 'Порядок должен быть от $minOrderValue до $maxOrderValue';
    }
    return null;
  }

  static String? validateId(String? id, {String fieldName = 'ID'}) {
    if (id == null || id.isEmpty) {
      return '$fieldName не может быть пустым';
    }
    if (!RegExp(r'^[a-zA-Z0-9_-]{1,64}$').hasMatch(id)) {
      return '$fieldName содержит недопустимые символы';
    }
    return null;
  }

  static String? validateTaskMove({
    required String taskId,
    required String newParentId,
    required int newOrder,
    String? oldParentId,
    int? oldOrder,
  }) {
    if (oldParentId == newParentId && oldOrder == newOrder) {
      return 'Задача уже находится в этой позиции';
    }

    if (taskId == newParentId) {
      return 'Нельзя переместить задачу в саму себя';
    }

    final orderError = validateOrder(newOrder);
    if (orderError != null) return orderError;

    return null;
  }

  static String? validatePeriod({
    required DateTime start,
    required DateTime end,
  }) {
    if (start.isAfter(end)) {
      return 'Дата начала не может быть позже даты окончания';
    }

    const maxDays = 365;
    if (end.difference(start).inDays > maxDays) {
      return 'Период не должен превышать $maxDays дней';
    }
    return null;
  }
}
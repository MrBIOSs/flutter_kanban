# 📋 Kanban Web App
> Тестовое задание канбан-доска - аналог Trello. Реализована на Flutter Web и SOLID.

## 🏗 Архитектура и принципы
- **Feature-First**: Вертикальное разделение по доменным зонам. Каждая фича - изолированный bounded context со своими слоями `view`, `logic` и `model`.
- **SOLID & ООП**: Композиция вместо наследования, иммутабельные модели данных, инверсия зависимостей через явные интерфейсы.
- **Роутинг**: Декларативная навигация через `go_router` с поддержкой path/query-параметров и deep links.
- **State Management**: Provider для предсказуемого управления состоянием и минимизации перерисовок.

## 🛠 Стек технологий
| Категория           | Технология          |
|---------------------|---------------------|
| Фреймворк           | Flutter Web (Dart **>=3.10.7**) |
| Роутинг             | **go_router**           |
| Сеть                | **dio**                 |
| Состояние | **provider**            |
| Модели    | **freezed**, **json_serializable** |

## ✨ Реализованный функционал
- [x] Drag & Drop карточек между колонками с плавными анимациями
- [x] CRUD-операции для колонок и карточек
- [x] Адаптивная вёрстка (desktop & tablet breakpoints)

## 🚀 Установка и запуск
### Требования
- Dart SDK `>=3.10.7`
- Браузер Chrome / Edge 

### Запуск в режиме разработки
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome --web-renderer canvaskit
```

Чтобы браузер не блокировал запросы с localhost запускать надо через
```bash
flutter run -d chrome --web-browser-flag "--disable-web-security"
```
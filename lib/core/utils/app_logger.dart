import 'package:talker_flutter/talker_flutter.dart';

class AppLogger {
  AppLogger._();

  static Talker get instance => _instance;

  static final _instance = Talker(
    settings: TalkerSettings(
      maxHistoryItems: 100,
    ),
  );
}
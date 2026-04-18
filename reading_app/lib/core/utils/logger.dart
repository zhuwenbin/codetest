import 'package:flutter/foundation.dart';

class Logger {
  static void d(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag ?? 'DEBUG';
      print('[$logTag] $message');
    }
  }

  static void i(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag ?? 'INFO';
      print('\x1B[34m[$logTag] $message\x1B[0m');
    }
  }

  static void w(String message, [String? tag]) {
    if (kDebugMode) {
      final logTag = tag ?? 'WARNING';
      print('\x1B[33m[$logTag] $message\x1B[0m');
    }
  }

  static void e(String message, [String? tag, Object? error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      final logTag = tag ?? 'ERROR';
      print('\x1B[31m[$logTag] $message\x1B[0m');
      if (error != null) {
        print('\x1B[31mError: $error\x1B[0m');
      }
      if (stackTrace != null) {
        print('\x1B[31mStackTrace: $stackTrace\x1B[0m');
      }
    }
  }
}

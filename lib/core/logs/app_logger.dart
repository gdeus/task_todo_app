import 'package:flutter/material.dart';

abstract class AppLogger {
  static void log({
    required String serviceName,
    required Object codeId,
    required Object method,
    required Object namespace,
    String? publicMessage,
    Object? details,
  }) {
    debugPrint(
      '-----------------------------------------------------------------------',
    );
    debugPrint('''
    -- LOG: ${serviceName.toUpperCase()} --
    - CODE|ID: $codeId
    - MESSAGE: $publicMessage
    - METHOD|FUNCTION: ${method.toString()}
    - NAMESPACE: $namespace
    - DETAILS|DATA: $details''');
    debugPrint(
      '-----------------------------------------------------------------------',
    );
  }
}

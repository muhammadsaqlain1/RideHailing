import 'dart:developer' as dev;

/// Tiny logging helper (no print). Swap for a real logger later.
void appLog(String message, {String name = 'app'}) =>
    dev.log(message, name: name);

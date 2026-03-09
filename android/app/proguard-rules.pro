# 1. ML Kit Fixes
-dontwarn com.google.mlkit.vision.text.chinese.**
-dontwarn com.google.mlkit.vision.text.devanagari.**
-dontwarn com.google.mlkit.vision.text.japanese.**
-dontwarn com.google.mlkit.vision.text.korean.**
-dontwarn com.google.android.gms.internal.mlkit_vision_text_common.**

# 2. Play Core / Deferred Components Fixes
-dontwarn com.google.android.play.core.**

# 3. Image Picker & Pigeon Fixes
-keep class io.flutter.plugins.imagepicker.** { *; }
-keep class dev.flutter.pigeon.** { *; }
-keep class dev.flutter.pigeon.image_picker_android.** { *; }

# 4. Background Isolate / Binary Messenger Fixes
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.embedding.engine.systemchannels.** { *; }
-keep class io.flutter.embedding.engine.FlutterJNI { *; }
-keep class io.flutter.embedding.engine.dart.DartMessenger { *; }
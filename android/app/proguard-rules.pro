# --- VOSK / JNA RULES ---

# Keep JNA classes so they aren't stripped
-keep class com.sun.jna.** { *; }
-keepclassmembers class * extends com.sun.jna.** { public *; }

# SUPPRESS WARNINGS (The Fix for your Error)
# JNA references java.awt (Desktop UI) which doesn't exist on Android.
# We tell R8 to ignore these missing classes because we won't call them.
-dontwarn java.awt.**
-dontwarn com.sun.jna.**
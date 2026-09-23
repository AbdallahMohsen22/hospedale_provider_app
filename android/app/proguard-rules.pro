# Keep BouncyCastle classes
-dontwarn org.bouncycastle.**
-keep class org.bouncycastle.** { *; }

# Keep Conscrypt
-dontwarn org.conscrypt.**
-keep class org.conscrypt.** { *; }

# Keep OpenJSSE
-dontwarn org.openjsse.**
-keep class org.openjsse.** { *; }

# The Pusher Java client (pulled in transitively by pusher_channels_flutter)
# references org.slf4j.LoggerFactory, which soft-references
# org.slf4j.impl.StaticLoggerBinder (an slf4j 1.x logging backend, e.g.
# slf4j-simple/logback) - this project bundles no such backend, since slf4j
# is designed to fall back to a no-op logger at runtime when no binder is
# found. R8 in release mode treats that reference as a hard error unless
# told to ignore it (see build/app/outputs/mapping/release/missing_rules.txt).
-dontwarn org.slf4j.**

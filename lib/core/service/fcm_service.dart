import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hospedale_provider_app/core/config/app_navigator.dart';
import 'package:hospedale_provider_app/core/constants/cache_constants.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/helpers/cache_helper.dart';
import 'package:hospedale_provider_app/features/chat/data/models/chat_model.dart';

// Background message handler - extracted to top level
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  FcmService._logMessage(message, "BACKGROUND");
  await FcmService._showNotification(message);
}

class FcmService {
  // Private static instances
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  // Notification settings constants
  static const _androidSettings = AndroidInitializationSettings(
    '@drawable/ic_notification',
  );
  static const _iosSettings = DarwinInitializationSettings();
  static const _initSettings = InitializationSettings(
    android: _androidSettings,
    iOS: _iosSettings,
  );

  /// Main FCM initialization method
  static Future<void> fcmInit() async {
    try {
      _logInit();
      await _initLocalNotifications();
      await _requestPermissions();
      _setupMessageHandlers();
      _setupTokenRefresh();
      await getDeviceToken();
      await _testNotificationPermissions();
      debugPrint("✅ FCM initialization completed successfully");
    } catch (e, st) {
      _logError("FCM initialization failed", e, st);
    }
  }

  /// Initialize local notifications with tap handling
  static Future<void> _initLocalNotifications() async {
    debugPrint("🔔 Initializing local notifications...");

    final initialized = await _localNotifications.initialize(
      _initSettings,
      onDidReceiveNotificationResponse: _handleNotificationTap,
    );

    if (initialized ?? false) {
      await _createNotificationChannels();
      debugPrint("✅ Local notifications initialized successfully");
    } else {
      debugPrint("❌ Failed to initialize local notifications");
    }
  }

  /// Handle notification tap (the app's own locally-shown banner, tapped
  /// while the app was backgrounded or fully closed). By this point the
  /// original `RemoteMessage.data` map is gone, so all routing info has to
  /// survive as the local notification's string `payload` (see
  /// [_buildPayload]).
  static void _handleNotificationTap(NotificationResponse details) {
    debugPrint("🔔 Notification tapped: ${details.payload}");

    final payload = details.payload;
    final chat = _decodeChatPayload(payload);
    if (chat != null) {
      _navigateToChat(chat);
      return;
    }

    final visitId = int.tryParse(payload ?? '');
    if (visitId != null) {
      _navigateToVisitTracking(visitId);
    } else {
      _navigateToNotifications();
    }
  }

  /// Create Android notification channels
  static Future<void> _createNotificationChannels() async {
    final androidPlugin = _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidPlugin != null) {
      const channels = [
        AndroidNotificationChannel(
          FirebaseConstants.fcmChannelId,
          'High Importance Notifications',
          description: 'This channel is used for important notifications.',
          importance: Importance.max,
          enableLights: true,
        ),
        AndroidNotificationChannel(
          'test_channel',
          'Test Notifications',
          description: 'Test channel for debugging',
          importance: Importance.max,
        ),
      ];

      for (final channel in channels) {
        await androidPlugin.createNotificationChannel(channel);
      }
      debugPrint("✅ Android notification channels created");
    }
  }

  /// Request notification permissions
  static Future<void> _requestPermissions() async {
    try {
      debugPrint("📋 Checking notification permissions...");

      final settings = await _messaging.getNotificationSettings();

      if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
        debugPrint("📋 Requesting notification permissions...");
        final result = await _messaging.requestPermission();
        _logPermissionResult(result);
      } else {
        _logPermissionResult(settings);
      }

      // Android 13+ specific permissions
      if (Platform.isAndroid) {
        final androidPlugin = _localNotifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

        if (androidPlugin != null) {
          final enabled = await androidPlugin.areNotificationsEnabled();
          if (enabled == false) {
            debugPrint(
              "📱 Requesting Android-specific notification permission...",
            );
            await androidPlugin.requestNotificationsPermission();
          }
          debugPrint("📱 Android notifications enabled: $enabled");
        }
      }
    } catch (e) {
      if (e.toString().contains('already running')) {
        debugPrint(
          "⚠️ A permission request is already running; skipping redundant call.",
        );
      } else {
        debugPrint("❌ Permission request failed: $e");
      }
    }
  }

  /// Setup message handlers
  static void _setupMessageHandlers() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    _handleAppOpenedFromNotification();
    debugPrint("✅ Message handlers registered");
  }

  /// Handle foreground messages
  static void _handleForegroundMessage(RemoteMessage message) {
    _logMessage(message, "FOREGROUND");
    _showNotification(message);
    _handleForegroundNavigation(message);
  }

  /// Handle app opened from notification (the OS/FCM-generated system
  /// notification tapped while the app was backgrounded or terminated).
  static void _handleAppOpenedFromNotification() {
    // From terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        debugPrint("🔔 App opened from terminated state: ${message.messageId}");
        _navigateFromMessageData(message.data);
      }
    });

    // From background state
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint("🔔 App opened from background: ${message.messageId}");
      _navigateFromMessageData(message.data);
    });
  }

  /// Route based on a push payload's data - a chat message (`event_type:
  /// chat` / `type: chat` with a `conversation_id`) goes to the chat, a
  /// visit/booking id goes to visit tracking, otherwise falls back to the
  /// generic notifications list.
  static void _navigateFromMessageData(Map<String, dynamic> data) {
    final chat = _extractChatModel(data);
    if (chat != null) {
      _navigateToChat(chat);
      return;
    }
    final visitId = _extractRoutableId(data);
    if (visitId != null) {
      _navigateToVisitTracking(visitId);
    } else {
      _navigateToNotifications();
    }
  }

  /// Setup token refresh listener
  static void _setupTokenRefresh() {
    _messaging.onTokenRefresh.listen((newToken) async {
      debugPrint("♻️ FCM Token refreshed: ${newToken.substring(0, 20)}...");
      await CacheHelper.setSecuredString(CacheConstants.fcmToken, newToken);
      AppVars.fcmToken = newToken;
    });
    debugPrint("✅ Token refresh listener registered");
  }

  /// Show notification
  static Future<void> _showNotification(RemoteMessage message) async {
    const notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        FirebaseConstants.fcmChannelId,
        'High Importance Notifications',
        channelDescription: 'This channel is used for important notifications.',
        importance: Importance.max,
        priority: Priority.high,
        icon: '@drawable/ic_notification',
        enableLights: true,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    final title = _extractTitle(message);
    final body = _extractBody(message);
    final notificationId = _generateNotificationId();

    debugPrint("📩 Showing notification - Title: $title, Body: $body");

    try {
      await _localNotifications.show(
        notificationId,
        title,
        body,
        notificationDetails,
        payload: _buildPayload(message.data),
      );
      debugPrint("✅ Notification shown successfully!");
    } catch (e) {
      debugPrint("❌ Failed to show notification: $e");
    }
  }

  /// Handle navigation for a message that arrives while the app is in the
  /// foreground (tapping the in-app toast/banner isn't required here since
  /// there's no separate tap event for foreground messages).
  static void _handleForegroundNavigation(RemoteMessage message) {
    final chat = _extractChatModel(message.data);
    if (chat != null) {
      debugPrint("🚀 Navigating to chat: ${chat.id}");
      _navigateToChat(chat);
      return;
    }
    final visitId = _extractRoutableId(message.data);
    if (visitId != null) {
      debugPrint("🚀 Navigating to visit tracking: $visitId");
      _navigateToVisitTracking(visitId);
    } else {
      debugPrint(
        "ℹ️ No visit_id/booking_id/conversation_id in payload; skipping navigation",
      );
    }
  }

  /// Get FCM token
  static Future<String?> getDeviceToken({int retries = 5}) async {
    try {
      debugPrint("🔑 Getting FCM token...");

      String? token;
      for (var i = 0; i < retries; i++) {
        token = await _messaging.getToken();
        if (token != null) break;
        debugPrint("⚠️ Token is null, retrying in 2s... (attempt ${i + 1})");
        await Future.delayed(const Duration(seconds: 2));
      }

      if (token != null) {
        debugPrint("✅ Got FCM Token: ${token.substring(0, 30)}...");
        await CacheHelper.setSecuredString(CacheConstants.fcmToken, token);
        AppVars.fcmToken = token;
        return token;
      } else {
        debugPrint("❌ Token still null after $retries attempts");
        return null;
      }
    } catch (e, st) {
      _logError("Get FCM Token failed", e, st);
      return null;
    }
  }

  /// Test FCM manually
  static Future<void> testFcm() async {
    debugPrint("🧪 Testing FCM manually...");
    final token = await CacheHelper.getSecuredString(CacheConstants.fcmToken);
    if (token != null) {
      debugPrint("🔑 Token: ${token.substring(0, 30)}...");
      debugPrint("📋 Full token: $token");
    } else {
      debugPrint("❌ No FCM token found");
    }
  }

  // ==================== Private Helper Methods ====================

  /// Test notification permissions
  static Future<void> _testNotificationPermissions() async {
    debugPrint("🧪 Testing notification permissions...");

    final settings = await _messaging.getNotificationSettings();
    debugPrint(
      "📋 Auth: ${settings.authorizationStatus}, "
      "Alert: ${settings.alert}, Badge: ${settings.badge}, Sound: ${settings.sound}",
    );

    // iOS APNS token
    if (Platform.isIOS) {
      final apnsToken = await _messaging.getAPNSToken();
      debugPrint("🍎 APNS Token: ${apnsToken?.substring(0, 20) ?? 'null'}...");
    }
  }

  /// Extract title from message
  static String _extractTitle(RemoteMessage message) =>
      message.data['title'] ?? message.notification?.title ?? 'إشعار جديد';

  /// Extract body from message
  static String _extractBody(RemoteMessage message) =>
      message.data['message'] ??
      message.data['body'] ??
      message.notification?.body ??
      'لديك إشعار جديد';

  /// Extract and parse a single numeric id field
  static int? _parseId(dynamic rawId) {
    if (rawId is int) return rawId;
    if (rawId is String) return int.tryParse(rawId);
    return null;
  }

  /// Extract the id to route on from a push payload's data map, preferring
  /// `visit_id` and falling back to `booking_id` (real doctor payloads use
  /// one of these - never `order_id`, which is a patient-app-only concept).
  static int? _extractRoutableId(Map<String, dynamic> data) =>
      _parseId(data['visit_id']) ?? _parseId(data['booking_id']);

  /// Build a minimal [ChatModel] from a chat push payload's data
  /// (`event_type`/`type: chat`, `conversation_id`, `sender_id`,
  /// `sender_name`). `ChatView` only ever reads `chat.id` and
  /// `chat.otherUser`, so this is enough to open straight into the
  /// conversation without a separate chat-list fetch.
  static ChatModel? _extractChatModel(Map<String, dynamic> data) {
    final isChat = data['event_type'] == 'chat' || data['type'] == 'chat';
    final conversationId = _parseId(data['conversation_id']);
    if (!isChat || conversationId == null) return null;
    return ChatModel(
      id: conversationId,
      otherUser: ChatUserModel(
        id: _parseId(data['sender_id']),
        name: data['sender_name']?.toString(),
      ),
    );
  }

  /// Encode the routing info a local notification's tap needs to survive as
  /// a plain string payload, since by tap time the original push `data` map
  /// is gone. Chat pushes are JSON-encoded; visit/booking pushes stay a bare
  /// id string for backward compatibility with [_handleNotificationTap].
  static String? _buildPayload(Map<String, dynamic> data) {
    final chat = _extractChatModel(data);
    if (chat != null) {
      return jsonEncode({
        'type': 'chat',
        'conversation_id': chat.id,
        'sender_id': chat.otherUser?.id,
        'sender_name': chat.otherUser?.name,
      });
    }
    return _extractRoutableId(data)?.toString();
  }

  /// Reverse of [_buildPayload]'s chat branch.
  static ChatModel? _decodeChatPayload(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    try {
      final decoded = jsonDecode(payload);
      if (decoded is! Map<String, dynamic> || decoded['type'] != 'chat') {
        return null;
      }
      final conversationId = _parseId(decoded['conversation_id']);
      if (conversationId == null) return null;
      return ChatModel(
        id: conversationId,
        otherUser: ChatUserModel(
          id: _parseId(decoded['sender_id']),
          name: decoded['sender_name']?.toString(),
        ),
      );
    } on FormatException {
      return null;
    }
  }

  /// Generate unique notification ID
  static int _generateNotificationId() =>
      DateTime.now().millisecondsSinceEpoch.remainder(100000);

  /// Navigate straight to Visit Tracking for the given visit/booking id -
  /// this is the safe universal target for any assignment/visit push
  /// notification (new assignment, arrival reminder, urgent alert, etc.),
  /// matching the in-app notification-card tap behavior.
  static void _navigateToVisitTracking(int visitId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppNavigator.navigatorKey.currentState?.pushNamed(
        visitTrackingPageRoute,
        arguments: visitId,
      );
    });
  }

  /// Navigate straight into the chat conversation for a chat push
  /// notification - matches the in-app notification-card tap behavior for
  /// `NewMessageNotification` items.
  static void _navigateToChat(ChatModel chat) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppNavigator.navigatorKey.currentState?.pushNamed(
        chatPageRoute,
        arguments: chat,
      );
    });
  }

  /// Navigate to notifications list
  static void _navigateToNotifications() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppNavigator.navigatorKey.currentState?.pushNamed(notificationsPageRoute);
    });
  }

  /// Log initialization info
  static void _logInit() {
    debugPrint("🚀 Starting FCM initialization...");
    debugPrint("📱 Platform: ${Platform.operatingSystem}");
    debugPrint("🔧 Debug mode: $kDebugMode");
  }

  /// Log message details
  static void _logMessage(RemoteMessage message, String type) {
    debugPrint("🔥🔥🔥 $type MESSAGE RECEIVED! 🔥🔥🔥");
    debugPrint("📩 ID: ${message.messageId}");
    debugPrint("📩 Data: ${message.data}");
    debugPrint("📩 Notification: ${message.notification?.toMap()}");
    debugPrint("📩 From: ${message.from}");
    debugPrint("📩 Sent: ${message.sentTime}");
  }

  /// Log permission results
  static void _logPermissionResult(NotificationSettings settings) {
    debugPrint(
      "📌 Permissions - Auth: ${settings.authorizationStatus}, "
      "Alert: ${settings.alert}, Badge: ${settings.badge}, Sound: ${settings.sound}",
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint("✅ Notification permissions granted");
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      debugPrint("⚠️ Provisional notification permissions granted");
    } else {
      debugPrint(
        "❌ Notification permissions denied: ${settings.authorizationStatus}",
      );
    }
  }

  /// Log and record errors
  static Future<void> _logError(
    String reason,
    dynamic error,
    StackTrace stackTrace,
  ) async {
    debugPrint("❌ $reason: $error");
    debugPrint("Stack trace: $stackTrace");
    await FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      reason: reason,
    );
  }
}

import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart'; // Token saqlash uchun qo'shing
import 'package:e_commerce/core/go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin
  _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin(); // Singleton instance
  final _firebaseMessaging = FirebaseMessaging.instance;
  static bool _initialized = false; // Init holatini kuzatish

  Future<void> initNotification() async {
    if (_initialized) return; // Duplicate init ni oldini olish
    _initialized = true;

    // Ruxsat so'rash
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Token olish va saqlash
    try {
      final fcmToken = await _firebaseMessaging.getToken();
      log('FCM TOKEN: $fcmToken');

      // Firestore'ga saqlash (userId ni AuthBloc yoki current user dan oling)
      final userId = FirebaseAuth
          .instance
          .currentUser!
          .uid; // Masalan: AuthBloc.of(context).state.userId
      if (userId.isNotEmpty && fcmToken != null) {
        await FirebaseFirestore.instance.collection('users').doc(userId).set({
          'fcmToken': fcmToken,
        }, SetOptions(merge: true));
        log('Token Firestore\'ga saqlandi: $userId');
      }
    } catch (e) {
      log("Token olishda xato: $e");
    }

    // Foreground presentation options
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    // Local notifications init
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
          requestSoundPermission: true,
          requestBadgePermission: true,
          requestAlertPermission: true,
          defaultPresentSound: true,
        );

    await _flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        log("Notification bosildi: ${response.payload}");
        // Navigatsiya: masalan, order sahifasiga o'tish
        if (response.payload != null) {
          final data = response.payload!.split(','); // Payload ni parse qiling
          if (data[0] == 'order_confirmation') {
            AppRouter.router.go('/order/${data[1]}'); // Misol
          }
        }
      },
    );

    // iOS uchun local notification ruxsatlari
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    // Android channel

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
      playSound: true,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    // Foreground message handling (faqat bir marta)
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log("Foreground message: ${message.data}");
      final notification = message.notification;
      if (notification != null) {
        _showLocalNotification(notification, message.data['type']);
      }
    });

    // Boshqa handlers
    initPushNotification();
  }


  // Local notification ko'rsatish (helper method)
  Future<void> _showLocalNotification(
    RemoteNotification notification,
    String? payload,
  ) async {
    await _flutterLocalNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription: 'Important notifications',
          icon: '@mipmap/ic_launcher',
          playSound: true,
        ),
        iOS: const DarwinNotificationDetails(
          presentSound: true,
          sound: 'default',
        ),
      ),
      payload: payload ?? '',
    );
  }

  void handleMessage(RemoteMessage? message) {
    log("Message handled: ${message?.data}");
    if (message == null) return;
    log("Notification data: ${message.data}");

    // Navigatsiya logikasi (masalan, ilova ochiq bo'lsa)
    if (message.data['type'] == 'order_confirmation') {
      // AppRouter.router.go('/order/${message.data['orderId']}');
      log('Order sahifasiga o\'tish: ${message.data['orderId']}');
    } else if (message.data['type'] == 'new_sale') {
      // AppRouter.router.go('/sales');
      log('Sale sahifasiga o\'tish');
    }
  }

  Future<void> initPushNotification() async {
    // Initial message (ilova yopiq bo'lib ochilganda)
    RemoteMessage? initialMessage = await _firebaseMessaging
        .getInitialMessage();
    if (initialMessage != null) {
      handleMessage(initialMessage);
    }

    // Message opened app (ilova ishlayotgan bo'lsa)
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
  }

  // Topic ga obuna bo'lish (to'g'ri topic nomi bilan)
  Future<void> subscribeToTopic(String topic) async {
    if (topic.isEmpty) {
      log('Xato: Topic nomi bo\'sh');
      return;
    }
    await _firebaseMessaging.subscribeToTopic(topic);
    log('Topic ga obuna bo\'ldi: $topic');
  }

  // Eski sendMessage ni almashtiring
  Future<void> sendMessage(RemoteMessage? message) async {
    // Bu method server-side uchun emas, client-side da ishlatmang
    // Agar kerak bo'lsa, topic ga obuna bo'ling: subscribeToTopic('sales');
    if (message != null) {
      handleMessage(message);
    }
  }

  // Plugin instance ni olish uchun (boshqa joylarda ishlatish uchun)
  static FlutterLocalNotificationsPlugin get plugin =>
      _flutterLocalNotificationsPlugin;
}

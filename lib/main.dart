import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyAG9AAX3HDWDgQJRJ7DEm0opLuc8hAupds',
        authDomain: 'mobile-app-3ecc6.firebaseapp.com',
        databaseURL:
            'https://mobile-app-3ecc6-default-rtdb.firebaseio.com',
        projectId: 'mobile-app-3ecc6',
        storageBucket: 'mobile-app-3ecc6.firebasestorage.app',
        messagingSenderId: '714262656790',
        appId: '1:714262656790:web:b44d39104ba5e582858237',
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Студенческий кабинет',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B58),
        ),
        useMaterial3: true,
      ),
      home: const StudentPage(),
    );
  }
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final FirebaseAuth auth = FirebaseAuth.instance;

  bool loading = false;
  String? fcmToken;
  String pushStatus = '';

  StreamSubscription<RemoteMessage>? messageSubscription;

  @override
  void initState() {
    super.initState();

    if (!kIsWeb) {
      messageSubscription = FirebaseMessaging.onMessage.listen(
        (RemoteMessage message) {
          if (!mounted) return;

          final title = message.notification?.title ?? 'Уведомление';
          final body = message.notification?.body ?? '';

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$title\n$body')),
          );
        },
      );
    }
  }

  @override
  void dispose() {
    messageSubscription?.cancel();
    super.dispose();
  }

  // Подключение push-уведомлений
  Future<void> enablePush() async {
    try {
      final messaging = FirebaseMessaging.instance;
      final settings = await messaging.requestPermission();

      if (!mounted) return;

      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        setState(() {
          pushStatus = 'Уведомления запрещены';
        });
        return;
      }

      final token = await messaging.getToken();

      if (!mounted) return;

      setState(() {
        fcmToken = token;
        pushStatus = token == null
            ? 'Токен пока недоступен'
            : 'Уведомления подключены';
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        pushStatus = 'Ошибка: $error';
      });
    }
  }

  // Копирование FCM-токена
  Future<void> copyToken() async {
    final token = fcmToken;
    if (token == null) return;

    await Clipboard.setData(ClipboardData(text: token));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('FCM-токен скопирован')),
    );
  }

  // Авторизация и выход
  Future<void> changeAuth() async {
    if (loading) return;

    setState(() => loading = true);

    try {
      if (auth.currentUser != null) {
        await auth.signOut();
      } else {
        final provider = GithubAuthProvider();

        if (kIsWeb) {
          await auth.signInWithPopup(provider);
        } else {
          await auth.signInWithProvider(provider);
        }
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF4F1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF176B58),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Студенческий кабинет'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: StreamBuilder<User?>(
            stream: auth.authStateChanges(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }

              final user = snapshot.data;

              return Container(
                constraints: const BoxConstraints(maxWidth: 400),
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      user == null
                          ? Icons.school_outlined
                          : Icons.account_circle,
                      size: 90,
                      color: const Color(0xFF176B58),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      user == null
                          ? 'Добро пожаловать!'
                          : 'Личный кабинет',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      user == null
                          ? 'Войдите через аккаунт GitHub'
                          : 'Пользователь: ${user.displayName ?? user.email ?? user.uid}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    if (user?.displayName != null &&
                        user?.email != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          user!.email!,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: loading ? null : changeAuth,
                        icon: Icon(
                          user == null ? Icons.login : Icons.logout,
                        ),
                        label: Text(
                          loading
                              ? 'Подождите...'
                              : user == null
                                  ? 'Войти через GitHub'
                                  : 'Выйти из аккаунта',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF176B58),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    // Push-уведомления Android
                    if (!kIsWeb &&
                        defaultTargetPlatform == TargetPlatform.android) ...[
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: enablePush,
                        icon: const Icon(Icons.notifications),
                        label: const Text('Включить уведомления'),
                      ),
                      if (pushStatus.isNotEmpty)
                        Text(
                          pushStatus,
                          textAlign: TextAlign.center,
                        ),
                      if (fcmToken != null)
                        TextButton.icon(
                          onPressed: copyToken,
                          icon: const Icon(Icons.copy),
                          label: const Text('Скопировать FCM-токен'),
                        ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/task_provider.dart';
import 'providers/user_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/home/tasks_screen.dart';
import 'screens/home/categories_screen.dart';
import 'screens/home/statistics_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/profile/settings_screen.dart';
import 'screens/profile/edit_profile.dart';
import 'screens/tasks/create_task.dart';
import 'screens/tasks/task_detail.dart';
import 'screens/tasks/shared_tasks.dart';
import 'models/task_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color seed = Colors.red.shade700;
    final Color onPrimary = Colors.white;

    // Thème Clair
    final baseLight = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.light,
      ).copyWith(
        primary: Colors.black,
        secondary: seed,
        onPrimary: onPrimary,
      ),
      useMaterial3: true,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: onPrimary,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: seed,
        foregroundColor: onPrimary,
        elevation: 4,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 2,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
    );

    // Thème Sombre
    final baseDark = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.dark,
      ).copyWith(
        primary: Colors.black,
        secondary: seed,
        onPrimary: onPrimary,
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFF0E0E0E),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: seed,
          foregroundColor: onPrimary,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: seed,
        foregroundColor: onPrimary,
        elevation: 4,
      ),
      appBarTheme: AppBarTheme(
        elevation: 2,
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white,
      ),
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'TaskHub',
            theme: baseLight,
            darkTheme: baseDark,
            themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
            home: const AuthWrapper(),
            // --- Navigation Nommée (Requirement Prof) ---
            routes: {
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/forgot-password': (context) => const ForgotPasswordScreen(),
              '/home': (context) => const HomeScreen(),
              '/tasks': (context) => const TasksScreen(),
              '/categories': (context) => const CategoriesScreen(),
              '/statistics': (context) => const StatisticsScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/settings': (context) => const SettingsScreen(),
              '/edit-profile': (context) => const EditProfileScreen(),
              '/create-task': (context) => const CreateTaskScreen(),
              '/shared-tasks': (context) => const SharedTasksScreen(),
            },
            onGenerateRoute: (settings) {
              if (settings.name == '/task-detail') {
                final task = settings.arguments as TaskModel?;
                return MaterialPageRoute(
                  builder: (context) => TaskDetailScreen(task: task),
                );
              }
              return null;
            },
          );
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<dynamic>(
      stream: context.watch<AuthProvider>().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}

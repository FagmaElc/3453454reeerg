import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/progress_provider.dart';
import 'providers/user_provider.dart';
import 'screens/auth_screen.dart';
import 'screens/courses_screen.dart';
import 'screens/profile_screen.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final userProvider = UserProvider();
  await userProvider.loadUsers();

  final progressProvider = ProgressProvider();
  if (userProvider.currentUser != null) {
    progressProvider.setUser(userProvider.currentUser!);
    await progressProvider.loadProgress();
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => userProvider),
        ChangeNotifierProvider(create: (_) => progressProvider),
      ],
      child: const MeduolingoApp(),
    ),
  );
}

class MeduolingoApp extends StatelessWidget {
  const MeduolingoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).currentUser;

    return MaterialApp(
      title: 'Meduolingo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: user == null ? const AuthScreen() : const CoursesScreen(),
      routes: {
  '/profile': (_) => const ProfileScreen(),
},

    );
  }
}

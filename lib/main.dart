import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/login_screen.dart';
import 'screens/posts_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_colors.dart';
import 'providers/post_provider.dart';
import 'controllers/post_controller.dart';
import 'services/api_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  runApp(PanelKitaApp(isLoggedIn: isLoggedIn));
}

class PanelKitaApp extends StatelessWidget {
  final bool isLoggedIn;

  const PanelKitaApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PostProvider(
            controller: PostController(apiService: ApiService()),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'PanelKita',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
          textTheme: GoogleFonts.plusJakartaSansTextTheme(),
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        ),
        home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
        routes: {
          '/home': (_) => const HomeScreen(),
          '/posts': (_) => const PostsScreen(),
          '/login': (_) => const LoginScreen(),
        },
      ),
    );
  }
}

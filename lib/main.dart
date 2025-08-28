import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/firebase_options.dart';
import 'package:ui_clone/pages/home_page.dart';
import 'package:ui_clone/pages/loading_screen.dart';
import 'package:ui_clone/routes_map.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ThemeMode _themeMode = ThemeMode.light;

  // void _toggleTheme(bool isDarkMode) {
  //   setState(() {
  //     _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: 'Moth',
      themeMode: _themeMode,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
            color: Color.fromRGBO(246, 246, 246, 1),
            centerTitle: true,
            actionsIconTheme: IconThemeData(
              size: 10.px,
            ),
            titleTextStyle: Theme.of(context).textTheme.titleMedium),
        scaffoldBackgroundColor: Color.fromRGBO(246, 246, 246, 1),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(
              TextStyle(color: Colors.black),
            ),
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
            backgroundColor: Color.fromRGBO(246, 246, 246, 1)),
        textTheme: TextTheme(
          bodySmall: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12.px,
            fontWeight: FontWeight.w400,
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14.px,
            fontWeight: FontWeight.w400,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16.px,
            fontWeight: FontWeight.w600,
          ),
          titleMedium: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16.px,
            fontWeight: FontWeight.w700,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromRGBO(0, 0, 0, 1),
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      routes: routes,
      debugShowCheckedModeBanner: false,
      home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              Center(
                child: AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  child: RotationTransition(
                    turns: AlwaysStoppedAnimation(1 / 360),
                    child: Image.asset('assets/images/moth sec 1.png'),
                  ),
                ),
              );
            }
            if (snapshot.hasData) {
              return const HomePage();
            }
            return const LoadingScreen();
          }),
    );
  }
}

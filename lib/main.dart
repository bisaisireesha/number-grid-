import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation to vertical for premium, clean layout control
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const NumGridApp());
}

class NumGridApp extends StatelessWidget {
  const NumGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        
        // Update system UI overlay based on current theme
        SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: currentMode == ThemeMode.dark ? Brightness.light : Brightness.dark,
          statusBarBrightness: currentMode == ThemeMode.dark ? Brightness.dark : Brightness.light,
          systemNavigationBarColor: currentMode == ThemeMode.dark ? const Color(0xFF121212) : const Color(0xFFF5F7FA),
          systemNavigationBarIconBrightness: currentMode == ThemeMode.dark ? Brightness.light : Brightness.dark,
        ));

        return MaterialApp(
          title: 'NumGrid',
          debugShowCheckedModeBanner: false,
          
          themeMode: currentMode,
          
          // Light Theme Configuration
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF5F7FA),
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF9C27B0),
              secondary: Color(0xFF2196F3),
              surface: Colors.white,
              error: Color(0xFFFF3B30),
            ),
            textTheme: TextTheme(
              displayLarge: const TextStyle(fontFamily: 'Montserrat', color: Color(0xFF212121), fontWeight: FontWeight.bold),
              bodyLarge: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF212121)),
              bodyMedium: TextStyle(fontFamily: 'Montserrat', color: Color(0xFF757575)),
            ),
            bottomSheetTheme: const BottomSheetThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
          ),
          
          // Premium dark design system setup
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF9C27B0),
              secondary: Color(0xFF2196F3),
              surface: Color(0xFF1E1E1E),
              error: Color(0xFFFF3B30),
            ),
            textTheme: TextTheme(
              displayLarge: const TextStyle(fontFamily: 'Montserrat', color: Colors.white, fontWeight: FontWeight.bold),
              bodyLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white),
              bodyMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white70),
            ),
            bottomSheetTheme: const BottomSheetThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}

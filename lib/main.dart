import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';

void main() {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set transparent and dark status overlays for seamless screen edges
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: Color(0xFF07040F),
    systemNavigationBarIconBrightness: Brightness.light,
  ));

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
    return MaterialApp(
      title: 'NumGrid',
      debugShowCheckedModeBanner: false,
      
      // Premium dark design system setup
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF07040F),
        
        // Deep indigo and neon purple color scheme
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF7F00FF),
          secondary: Color(0xFFE100FF),
          surface: Color(0xFF130E26),
          error: Color(0xFFFF3B30),
        ),
        
        // Premium typography specifications
        textTheme: TextTheme(
          displayLarge: const TextStyle(fontFamily: 'Montserrat', color: Colors.white, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontFamily: 'Montserrat', color: Colors.white.withValues(alpha: 0.85)),
          bodyMedium: TextStyle(fontFamily: 'Montserrat', color: Colors.white.withValues(alpha: 0.7)),
        ),
        
        // Bottom sheet configuration
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

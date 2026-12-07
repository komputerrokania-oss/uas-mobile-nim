
import 'package:flutter/material.dart';
import 'services/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WisataKuApp());
}

class WisataKuApp extends StatelessWidget {
  const WisataKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WisataKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3985D6),
        ),
        scaffoldBackgroundColor: const Color(0xFFF3F8FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3985D6),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HalamanAwal(),
    );
  }
}

class HalamanAwal extends StatelessWidget {
  const HalamanAwal({super.key});

  Future<bool> cekStatusLogin() async {
    return await AuthService().cekLogin();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: cekStatusLogin(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.data == true) {
          return const HomeScreen();
        }

        return const LoginScreen();
      },
    );
  }
}

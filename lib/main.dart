import 'package:flutter/material.dart';
import 'giaodien.dart';
import 'login_screen.dart';
import 'login_service.dart';
import 'services/cart_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MakeupStoreApp());
}

class MakeupStoreApp extends StatefulWidget {
  const MakeupStoreApp({super.key});

  @override
  State<MakeupStoreApp> createState() => _MakeupStoreAppState();
}

class _MakeupStoreAppState extends State<MakeupStoreApp> {
  final LoginService _loginService = LoginService();
  final CartService _cartService = CartService();

  Map<String, dynamic>? _userProfile;
  bool _loggedIn = false;

  void _login() {
    setState(() {
      _userProfile = _loginService.profile;
      _loggedIn = true;
    });
  }

  void _logout() {
    _cartService.clearCart();
    _loginService.logout();
    setState(() {
      _userProfile = null;
      _loggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    const pink = Color(0xFFD66B87);
    return MaterialApp(
      title: 'GlowUp Makeup Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF9FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: pink,
          primary: pink,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF333333),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: _loggedIn
          ? MainScreen(
              cartService: _cartService,
              userProfile: _userProfile ?? const {},
              onLogout: _logout,
            )
          : LoginScreen(loginService: _loginService, onLogin: _login),
    );
  }
}

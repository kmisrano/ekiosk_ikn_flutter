import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home/my_homepage.dart';
import 'package:kiosk_mode/kiosk_mode.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  startKioskMode();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Otorita IKN e-kiosk',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 219, 183, 121)),
      ),
      home: MyHomePage(title: 'Kantor Otorita IKN',),
    );
  }
}


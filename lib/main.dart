import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nextera_infotech/SplaceScreen/splacescreen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @  override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NextEra Infotech',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF051125), // Fixes white flash
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff49a7da),
          brightness: Brightness.dark, // Ensures default backgrounds are dark
        ),
      ),
      home: const Splacescreen(),
    );
  }
}
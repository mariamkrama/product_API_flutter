// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:product_api/screens/home_screen.dart';
import 'package:product_api/providers/cart_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        title: 'Products API',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor:Color.fromARGB(255, 189, 39, 114)),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
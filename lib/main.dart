import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/view/checkOut/check_out_view.dart';
import 'package:shopping_cart/view/home/home_view.dart';
import 'package:shopping_cart/view/landing/landing_view.dart';

void main() {
  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LandingView()
      
    );
  }
}

import 'package:e_commerce/Cart/CartProvider.dart';
import 'package:e_commerce/Home.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Products/CarProvider.dart';


void main() {

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CarProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Shop',
      home: Home()
    );
  }
}



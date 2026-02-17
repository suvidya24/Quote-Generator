import 'package:flutter/material.dart';
import 'package:random_quote/screens/MyHome.dart';

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Quote',
      debugShowCheckedModeBanner: false, // --> Remove debug banner
       home: const QuoteScreen()
       );
  }
}



import 'package:flutter/material.dart';
import 'screens/quote_screen.dart';

void main() {
  runApp(const QuoteGeneratorApp());
}

class QuoteGeneratorApp extends StatelessWidget {
  const QuoteGeneratorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Quote Generator',

      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Georgia'),
      home: const QuoteScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

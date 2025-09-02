import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';
import '../widgets/quote_card.dart';
import '../widgets/new_quote_button.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({Key? key}) : super(key: key);

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen>
    with SingleTickerProviderStateMixin {
  late Quote _currentQuote;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final QuoteService _quoteService = QuoteService();

  @override
  void initState() {
    super.initState();
    _setupAnimation();
    _generateRandomQuote();
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _setupAnimation() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  void _generateRandomQuote() {
    setState(() {
      _currentQuote = _quoteService.getRandomQuote();
    });
  }

  void _handleNewQuote() {
    _animationController.reset();
    _generateRandomQuote();
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Random Quote Generator',
          style: TextStyle(fontWeight: FontWeight.w300, letterSpacing: 1.0),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.grey[800],
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: QuoteCard(
                    quote: _currentQuote,
                    fadeAnimation: _fadeAnimation,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              NewQuoteButton(onPressed: _handleNewQuote),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

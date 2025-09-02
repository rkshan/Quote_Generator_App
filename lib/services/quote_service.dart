import 'dart:math';
import '../models/quote.dart';
import '../data/quote_data.dart';

class QuoteService {
  final Random _random = Random();

  Quote getRandomQuote() {
    return QuoteData.quotes[_random.nextInt(QuoteData.quotes.length)];
  }

  int getTotalQuotesCount() {
    return QuoteData.quotes.length;
  }
}

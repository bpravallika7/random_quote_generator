import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: QuoteApp()));

class QuoteApp extends StatefulWidget {
  @override
  State<QuoteApp> createState() => _QuoteAppState();
}

class _QuoteAppState extends State<QuoteApp> {
  List<String> quotes = [
    "Never give up. Great things take time.",
    "Mistakes are proof that you are trying.",
    "Great things never come from comfort zones.",
    "Don't watch the clock; do what it does. Keep going.",
    "Every expert was once a beginner.",
    "The harder you work for something, the greater you'll feel when you achieve it.",
    "Difficult roads often lead to beautiful destinations.",
    "Push yourself because no one else is going to do it for you.",
  ];

  String quote = "Click button for quote";

  void generateQuote() {
    setState(() {
      quote = quotes[Random().nextInt(quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quote Generator")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(quote,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24)),
            ),
            ElevatedButton(
              onPressed: generateQuote,
              child: Text("Generate Quote"),
            )
          ],
        ),
      ),
    );
  }
}
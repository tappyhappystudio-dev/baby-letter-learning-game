import 'dart:math';
import 'package:flutter/material.dart';

class FindSyllabaryScreen extends StatefulWidget {
  const FindSyllabaryScreen({Key? key}) : super(key: key);

  @override
  State<FindSyllabaryScreen> createState() => _FindSyllabaryScreenState();
}

class _FindSyllabaryScreenState extends State<FindSyllabaryScreen> {
  final List<String> syllabaryAlphabet = ['Ꭰ', 'Ꭱ', 'Ꭲ', 'Ꭳ', 'Ꭴ', 'Ꭵ', 'Ꭶ', 'Ꭽ', 'Ꮃ', 'Ꮎ', 'Ꮖ'];
  late String currentTarget;
  late List<String> options;
  int score = 0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _generateLevel();
  }

  void _generateLevel() {
    setState(() {
      currentTarget = syllabaryAlphabet[_random.nextInt(syllabaryAlphabet.length)];
      Set<String> choices = {currentTarget};
      while (choices.length < 4) {
        choices.add(syllabaryAlphabet[_random.nextInt(syllabaryAlphabet.length)]);
      }
      options = choices.toList()..shuffle();
    });
  }

  void _checkChoice(String chosen) {
    if (chosen == currentTarget) {
      setState(() {
        score += 10;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🎉 Awesome job! You found it!'),
          duration: Duration(milliseconds: 600),
          backgroundColor: Colors.green,
        ),
      );
      _generateLevel();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('❌ Not that one, try again!'),
          duration: Duration(milliseconds: 600),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find the Syllabary! 🔍'),
        backgroundColor: Colors.green,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Center(
              child: Text(
                'Score: $score ⭐',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/find_syllabary_background.png'),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
          gradient: LinearGradient(
            colors: [Colors.green.shade100, Colors.teal.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Can you find this syllabary?',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.orange, width: 4),
              ),
              child: Text(
                currentTarget,
                style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: options.map((opt) {
                return GestureDetector(
                  onTap: () => _checkChoice(opt),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 4),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(2, 4))
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      opt,
                      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

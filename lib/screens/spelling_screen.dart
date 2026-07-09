import 'package:flutter/material.dart';

class SpellingScreen extends StatefulWidget {
  const SpellingScreen({Key? key}) : super(key: key);

  @override
  State<SpellingScreen> createState() => _SpellingScreenState();
}

class _SpellingScreenState extends State<SpellingScreen> {
  final List<Map<String, dynamic>> words = [
    {
      'english': 'Hello',
      'cherokee': 'ᏏᏲ', // Siyo
      'phonetic': 'Siyo',
      'image': 'assets/matching_and_spelling_images/hello_person.png',
      'syllables': ['Ꮟ', 'Ᏺ'],
    },
    {
      'english': 'Thank You',
      'cherokee': 'ᏩᏙ', // Wado
      'phonetic': 'Wado',
      'image': 'assets/matching_and_spelling_images/thank_you_person.png',
      'syllables': ['Ꮹ', 'Ꮩ'],
    },
    {
      'english': 'Two',
      'cherokee': 'ᏔᎵ', // Tali
      'phonetic': 'Tali',
      'image': 'assets/matching_and_spelling_images/two.png',
      'syllables': ['Ꮤ', 'Ꮅ'],
    }
  ];

  int currentWordIdx = 0;
  List<String> userSpelling = [];
  List<String> pool = [];

  @override
  void initState() {
    super.initState();
    _loadWord();
  }

  void _loadWord() {
    userSpelling.clear();
    var currentWord = words[currentWordIdx];
    pool = List<String>.from(currentWord['syllables'])..shuffle();
    // Add some distractor syllabaries to make spelling games exciting
    pool.addAll(['Ꭰ', 'Ꭱ', 'Ꭲ', 'Ꭳ']..shuffle());
    pool = pool.sublist(0, 5); // Keep max 5 cards for baby simplicity
    if (!pool.contains(currentWord['syllables'][0])) pool[0] = currentWord['syllables'][0];
    if (currentWord['syllables'].length > 1 && !pool.contains(currentWord['syllables'][1])) {
      pool[1] = currentWord['syllables'][1];
    }
    pool.shuffle();
  }

  void _addSyllable(String syl) {
    setState(() {
      userSpelling.add(syl);
      _checkAnswer();
    });
  }

  void _checkAnswer() {
    var target = words[currentWordIdx]['syllables'] as List<String>;
    if (userSpelling.length == target.length) {
      bool isCorrect = true;
      for (int i = 0; i < target.length; i++) {
        if (userSpelling[i] != target[i]) {
          isCorrect = false;
        }
      }

      if (isCorrect) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text('🎉 Awesome! ᏩᏙ (Wado)!'),
            content: Text('You spelled "${words[currentWordIdx]['cherokee']}" (${words[currentWordIdx]['phonetic']}) correctly!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentWordIdx = (currentWordIdx + 1) % words.length;
                    _loadWord();
                  });
                },
                child: const Text('Next Word ➡️', style: TextStyle(fontSize: 18, color: Colors.purple)),
              )
            ],
          ),
        );
      } else {
        // Reset spelling with cute feedback
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Try again, little learner! Let us reset the syllables.'),
            duration: Duration(milliseconds: 1500),
          ),
        );
        setState(() {
          userSpelling.clear();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var word = words[currentWordIdx];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spelling Fun! ✍️'),
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/spelling_background.png'),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
          gradient: LinearGradient(
            colors: [Colors.orange.shade100, Colors.yellow.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Display Target Word details
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.orange, width: 4),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        word['image'],
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.star, size: 80, color: Colors.orange),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'English: "${word['english']}"',
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.indigo),
                      ),
                      Text(
                        'Pronounced: ${word['phonetic']}',
                        style: const TextStyle(fontSize: 20, color: Colors.black87),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              // Spelling assembly area
              const Text('Assemble the Cherokee Syllabary here:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(word['syllables'].length, (index) {
                  bool filled = index < userSpelling.length;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: filled ? Colors.amberAccent : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.orange, width: 3),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      filled ? userSpelling[index] : '?',
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.purple),
                    ),
                  );
                }),
              ),
              const Spacer(),
              // Selection Syllabary Pool
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: pool.map((syl) {
                  return InkWell(
                    onTap: () => _addSyllable(syl),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.orangeAccent,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 2))],
                      ),
                      child: Text(
                        syl,
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

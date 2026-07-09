import 'package:flutter/material.dart';

class MatchingScreen extends StatefulWidget {
  const MatchingScreen({Key? key}) : super(key: key);

  @override
  State<MatchingScreen> createState() => _MatchingScreenState();
}

class _MatchingScreenState extends State<MatchingScreen> {
  // Matching dataset
  final List<Map<String, String>> items = [
    {'syllabary': 'ᏏᏲ', 'english': 'Hello', 'img': 'assets/matching_and_spelling_images/hello_person.png'},
    {'syllabary': 'ᏩᏙ', 'english': 'Thank You', 'img': 'assets/matching_and_spelling_images/thank_you_person.png'},
    {'syllabary': 'ᏔᎵ', 'english': 'Two', 'img': 'assets/matching_and_spelling_images/two.png'},
    {'syllabary': 'ᏣᎳᎩ', 'english': 'Cherokee', 'img': 'assets/matching_and_spelling_images/cherokee_flag.png'},
  ];

  String? selectedSyllabary;
  String? selectedEnglish;
  Map<String, String> matches = {}; // Saves successful matches

  void _onSyllabaryTap(String syl) {
    setState(() {
      selectedSyllabary = syl;
      _checkMatch();
    });
  }

  void _onEnglishTap(String eng) {
    setState(() {
      selectedEnglish = eng;
      _checkMatch();
    });
  }

  void _checkMatch() {
    if (selectedSyllabary != null && selectedEnglish != null) {
      // Find matching record
      bool isMatch = items.any((item) => item['syllabary'] == selectedSyllabary && item['english'] == selectedEnglish);
      if (isMatch) {
        setState(() {
          matches[selectedSyllabary!] = selectedEnglish!;
          selectedSyllabary = null;
          selectedEnglish = null;
        });

        if (matches.length == items.length) {
          // Win condition
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('🎉 Congratulations! ᏓᏤᎵᎦ!'),
              content: const Text('All matches are correct! You are a Cherokee Master!'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      matches.clear();
                    });
                  },
                  child: const Text('Play Again 🔄'),
                )
              ],
            ),
          );
        }
      } else {
        // Reset choices upon error with soft delay
        Future.delayed(const Duration(milliseconds: 400), () {
          setState(() {
            selectedSyllabary = null;
            selectedEnglish = null;
          });
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Generate lists shuffled
    List<String> syllabaries = items.map((i) => i['syllabary']!).toList();
    List<String> englishLabels = items.map((i) => i['english']!).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Cherokee & English 🧩'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/matching_background.png'),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.purple.shade100],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Column 1: Cherokee Syllabary cards
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: syllabaries.map((syl) {
                    bool isMatched = matches.containsKey(syl);
                    bool isSelected = selectedSyllabary == syl;
                    return InkWell(
                      onTap: isMatched ? null : () => _onSyllabaryTap(syl),
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: isMatched
                              ? Colors.grey.shade400
                              : isSelected
                                  ? Colors.yellow
                                  : Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isSelected ? Colors.amber : Colors.blueAccent,
                            width: 3,
                          ),
                          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          syl,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: isMatched ? Colors.grey : Colors.indigo,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(width: 40),
              // Column 2: English cards
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: englishLabels.map((eng) {
                    bool isMatched = matches.containsValue(eng);
                    bool isSelected = selectedEnglish == eng;
                    return InkWell(
                      onTap: isMatched ? null : () => _onEnglishTap(eng),
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: isMatched
                              ? Colors.grey.shade400
                              : isSelected
                                  ? Colors.yellow
                                  : Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: isSelected ? Colors.amber : Colors.purpleAccent,
                            width: 3,
                          ),
                          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          eng,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: isMatched ? Colors.grey : Colors.purple,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

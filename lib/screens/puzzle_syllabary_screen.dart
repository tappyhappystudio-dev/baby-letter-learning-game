import 'package:flutter/material.dart';

class PuzzleSyllabaryScreen extends StatefulWidget {
  const PuzzleSyllabaryScreen({Key? key}) : super(key: key);

  @override
  State<PuzzleSyllabaryScreen> createState() => _PuzzleSyllabaryScreenState();
}

class _PuzzleSyllabaryScreenState extends State<PuzzleSyllabaryScreen> {
  // Puzzle data for sliding tiles to learn sequence of characters
  final List<String> originalOrder = ['Ꭰ', 'Ꭱ', 'Ꭲ', 'Ꭳ', 'Ꭴ', 'Ꭵ', 'Ꭶ', 'Ꭽ', ''];
  late List<String> currentOrder;

  @override
  void initState() {
    super.initState();
    _resetPuzzle();
  }

  void _resetPuzzle() {
    setState(() {
      // Create solvable state or simple children-focused shuffle
      currentOrder = List<String>.from(originalOrder)..shuffle();
    });
  }

  void _onTileTap(int idx) {
    int emptyIdx = currentOrder.indexOf('');
    // Calculate if tapped tile is adjacent to empty spot
    if (_isAdjacent(idx, emptyIdx)) {
      setState(() {
        currentOrder[emptyIdx] = currentOrder[idx];
        currentOrder[idx] = '';
      });
      _checkWin();
    }
  }

  bool _isAdjacent(int i1, int i2) {
    int row1 = i1 ~/ 3;
    int col1 = i1 % 3;
    int row2 = i2 ~/ 3;
    int col2 = i2 % 3;
    return (row1 == row2 && (col1 - col2).abs() == 1) ||
           (col1 == col2 && (row1 - row2).abs() == 1);
  }

  void _checkWin() {
    bool win = true;
    for (int i = 0; i < originalOrder.length; i++) {
      if (currentOrder[i] != originalOrder[i]) {
        win = false;
        break;
      }
    }
    if (win) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('🎉 Brilliant Solver!'),
          content: const Text('You matched the complete grid correctly!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _resetPuzzle();
              },
              child: const Text('Reset'),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Syllabary Grid Slide Puzzle 🧩'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, size: 28),
            onPressed: _resetPuzzle,
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/puzzle_syllabary_background.png'),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
          gradient: LinearGradient(
            colors: [Colors.teal.shade50, Colors.blue.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Slide tiles to arrange in order: [Ꭰ, Ꭱ, Ꭲ, Ꭳ, Ꭴ, Ꭵ, Ꭶ, Ꭽ]',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: 320,
                height: 320,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.teal.shade800,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, idx) {
                    String val = currentOrder[idx];
                    if (val == '') {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.teal.shade900,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      );
                    }
                    return InkWell(
                      onTap: () => _onTileTap(idx),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.amberAccent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.orange, width: 3),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          val,
                          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.indigo),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

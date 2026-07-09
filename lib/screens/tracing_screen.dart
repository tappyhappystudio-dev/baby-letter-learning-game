import 'package:flutter/material.dart';

class TracingScreen extends StatefulWidget {
  const TracingScreen({Key? key}) : super(key: key);

  @override
  State<TracingScreen> createState() => _TracingScreenState();
}

class _TracingScreenState extends State<TracingScreen> {
  final List<Map<String, String>> traceItems = [
    {'character': 'Ꭰ', 'sound': 'a'},
    {'character': 'Ꭱ', 'sound': 'e'},
    {'character': 'Ꭲ', 'sound': 'i'},
    {'character': 'Ꭳ', 'sound': 'o'},
    {'character': 'Ꭴ', 'sound': 'u'},
    {'character': 'Ꭵ', 'sound': 'v'},
  ];

  int currentIndex = 0;
  List<Offset?> points = [];

  @override
  Widget build(BuildContext context) {
    var item = traceItems[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trace the Syllabary 🎨'),
        backgroundColor: Colors.pink,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, size: 28),
            onPressed: () => setState(() => points.clear()),
          )
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/backgrounds/tracing_background.png'),
            fit: BoxFit.cover,
            onError: (_, __) {},
          ),
          gradient: LinearGradient(
            colors: [Colors.pink.shade50, Colors.purple.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Row(
          children: [
            // Left Controller
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Syllabary: ${item['character']}',
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.pink),
                    ),
                    Text(
                      'Sounds like: "${item['sound']}"',
                      style: const TextStyle(fontSize: 22, color: Colors.indigo),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {
                        setState(() {
                          currentIndex = (currentIndex + 1) % traceItems.length;
                          points.clear();
                        });
                      },
                      child: const Text('Next Character ➡️', style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ],
                ),
              ),
            ),
            // Right Tracing Board Canvas
            Expanded(
              flex: 2,
              child: Container(
                margin: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.pink, width: 6),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    children: [
                      // Guide Character Display in the background
                      Center(
                        child: Opacity(
                          opacity: 0.15,
                          child: Text(
                            item['character']!,
                            style: const TextStyle(fontSize: 260, fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                        ),
                      ),
                      // Interactive Drawing Canvas overlay
                      GestureDetector(
                        onPanUpdate: (DragUpdateDetails details) {
                          RenderBox object = context.findRenderObject() as RenderBox;
                          Offset localPosition = object.globalToLocal(details.globalPosition);
                          setState(() {
                            points.add(localPosition);
                          });
                        },
                        onPanEnd: (DragEndDetails details) {
                          points.add(null);
                        },
                        child: CustomPaint(
                          painter: TracePainter(points: points),
                          size: Size.infinite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TracePainter extends CustomPainter {
  final List<Offset?> points;
  TracePainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.pinkAccent
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 12.0;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

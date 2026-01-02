import 'package:flutter/material.dart';

void main() {
  runApp(const PawsApp());
}

class PawsApp extends StatelessWidget {
  const PawsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Paws & Preferences',
      home: const SwipeScreen(),
    );
  }
}

class SwipeScreen extends StatefulWidget {
  const SwipeScreen({super.key});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  // =========================
  // STATE VARIABLES
  // =========================
  late List<String> cats;

  int currentIndex = 0;
  List<String> likedCats = [];
  bool showSummary = false;

  Offset dragOffset = Offset.zero;

  bool isHoveringRestart = false;
  bool isPressed = false;

  // =========================
  // MAIN BUILD METHOD
  // =========================
  @override
  void initState() {
    super.initState();
    generateCats();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 75, 128, 207), // light soft background
      body: SafeArea(
          child: showSummary
              ? buildSummary()
              : Column(
                  children: [
                    const SizedBox(height: 12),
                    const Text(
                      "Paws & Preferences 🐾",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    buildProgressBar(),
                    Expanded(child: buildSwipeArea()),
                  ],
                )),
    );
  }

  // =========================
  // Generate Cats
  // =========================
  void generateCats() {
    cats = List.generate(
      10,
      (i) =>
          "https://cataas.com/cat?width=400&height=600&random=${DateTime.now().millisecondsSinceEpoch + i}",
    );
  }

  // =========================
  // SWIPE AREA UI
  // =========================
  Widget buildSwipeArea() {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          dragOffset += Offset(details.delta.dx, 0);
        });
      },
      onHorizontalDragEnd: (_) {
        if (dragOffset.dx > 120) {
          likeCat();
        } else if (dragOffset.dx < -120) {
          dislikeCat();
        } else {
          setState(() => dragOffset = Offset.zero);
        }
      },
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(
            dragOffset.dx,
            dragOffset.dy,
            0,
          )..rotateZ((dragOffset.dx / 300).clamp(-0.4, 0.4)),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (currentIndex + 1 < cats.length)
                CatCard(imageUrl: cats[currentIndex + 1], scale: 0.95),
              CatCard(imageUrl: cats[currentIndex]),
            ],
          ),
        ),
      ),
    );
  }

  // =========================
  // PROGRESS BAR UI
  // =========================
  Widget buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LinearProgressIndicator(
            value: (currentIndex + 1) / cats.length,
            minHeight: 6,
            backgroundColor: Colors.grey.shade300,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 6),
          Text(
            "${currentIndex + 1} / ${cats.length}",
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  // =========================
  // SUMMARY SCREEN
  // =========================
  Widget buildSummary() {
    return Stack(
      children: [
        // ===== Main Content =====
        Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "You liked ${likedCats.length} cats 🐱",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                itemCount: likedCats.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      likedCats[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        // ===== Floating Restart Button =====
        Positioned(
          bottom: 24,
          left: 0,
          right: 0,
          child: Center(
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: restartApp,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: const Text(
                  "Discover More Cats",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =========================
  // LOGIC METHODS
  // =========================
  void likeCat() {
    likedCats.add(cats[currentIndex]);
    nextCat();
  }

  void dislikeCat() {
    nextCat();
  }

  void nextCat() {
    setState(() {
      dragOffset = Offset.zero;
      currentIndex++;

      if (currentIndex == cats.length) {
        showSummary = true;
      }
    });
  }

  void restartApp() {
    setState(() {
      generateCats(); // 🔄 NEW cats
      currentIndex = 0;
      likedCats.clear();
      showSummary = false;
      dragOffset = Offset.zero;
    });
  }
}

// =========================
// CAT CARD WIDGET
// =========================
class CatCard extends StatelessWidget {
  final String imageUrl;
  final double scale;

  const CatCard({
    super.key,
    required this.imageUrl,
    this.scale = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
          boxShadow: const [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black26,
            ),
          ],
        ),
      ),
    );
  }
}

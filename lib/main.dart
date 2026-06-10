
import 'package:flutter/material.dart';

void main() {
  runApp(const MCGGOverlayApp());
}

class MCGGOverlayApp extends StatelessWidget {
  const MCGGOverlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const OverlayHome(),
    );
  }
}

class OverlayHome extends StatefulWidget {
  const OverlayHome({super.key});

  @override
  State<OverlayHome> createState() => _OverlayHomeState();
}

class _OverlayHomeState extends State<OverlayHome> {
  final List<String> players = [
    "Player 1",
    "Player 2",
    "Player 3",
    "Player 4",
    "Player 5",
    "Player 6",
    "Player 7",
  ];

  final Set<int> deadPlayers = {};
  int currentIndex = 0;
  String prediction = "Player 2";

  void nextMatch() {
    int next = (currentIndex + 1) % players.length;

    if (deadPlayers.contains(next)) {
      int ghost = (next + 2) % players.length;
      int afterGhost = (ghost + 1) % players.length;

      prediction =
          "Ghost ${players[ghost]} → ${players[afterGhost]}";

      currentIndex = afterGhost;
    } else {
      prediction = players[next];
      currentIndex = next;
    }

    setState(() {});
  }

  void toggleDead(int index) {
    setState(() {
      if (deadPlayers.contains(index)) {
        deadPlayers.remove(index);
      } else {
        deadPlayers.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topRight,
          child: Container(
            width: 220,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "MCGG Overlay",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  prediction,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: nextMatch,
                  child: const Text("NEXT"),
                ),
                const SizedBox(height: 10),
                ...List.generate(players.length, (index) {
                  bool dead = deadPlayers.contains(index);

                  return GestureDetector(
                    onTap: () => toggleDead(index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: dead ? Colors.red : Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            players[index],
                            style:
                                const TextStyle(color: Colors.white),
                          ),
                          Text(
                            dead ? "DEAD" : "ALIVE",
                            style:
                                const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:hello/widgets/button_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final random = Random();

  int firstNumber = 0, secondNumber = 0;
  int correct = 0, incorrect = 0, attempts = 0;

  bool gameOver = false;
  String resultMessage = "";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate random numbers
  void generateNumbers() {
    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;
  }

  // Check answer and update score
  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    setState(() {
      if (firstNumber != secondNumber) {
        selectedNumber == max(firstNumber, secondNumber)
            ? correct++
            : incorrect++;
      }

      attempts++;

      if (attempts == 10) {
        gameOver = true;
        resultMessage = correct > incorrect
            ? "YOU WON!"
            : correct < incorrect
            ? "YOU LOST!"
            : "IT'S A DRAW!";
      } else {
        generateNumbers();
      }
    });
  }

  // Reset game
  void resetGame() {
    setState(() {
      correct = incorrect = attempts = 0;
      gameOver = false;
      resultMessage = "";
      generateNumbers();
    });
  }

  // Score card
  Widget scoreCard(String title, int value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 27),
            const SizedBox(height: 8),
            Text(
              "$value",
              style: TextStyle(
                color: color,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  // Number selection card
  Widget numberCard(int number, int index) {
    final colors = index == 0
        ? [const Color(0xFF6366F1), const Color(0xFF4338CA)]
        : [const Color(0xFFEC4899), const Color(0xFFBE185D)];

    return Expanded(
      child: GestureDetector(
        onTap: gameOver ? null : () => checkAnswer(number),
        child: Container(
          height: 145,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "OPTION ${index + 1}",
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 10),
              Text(
                "$number",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Icon(Icons.touch_app, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("NUMBER MASTER"),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(
                Icons.bolt_rounded,
                color: Color(0xFFFACC15),
                size: 55,
              ),

              const Text(
                "Find The Bigger Number",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Choose the highest number to score points!",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),

              const SizedBox(height: 30),

              // Game progress
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "GAME PROGRESS",
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          "$attempts / 10",
                          style: const TextStyle(
                            color: Color(0xFFFACC15),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    LinearProgressIndicator(
                      value: attempts / 10,
                      minHeight: 9,
                      backgroundColor: Colors.white12,
                      color: const Color(0xFFFACC15),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Scoreboard
              Row(
                children: [
                  scoreCard(
                    "Correct",
                    correct,
                    Colors.greenAccent,
                    Icons.check_circle_outline,
                  ),
                  const SizedBox(width: 12),
                  scoreCard(
                    "Incorrect",
                    incorrect,
                    Colors.redAccent,
                    Icons.cancel_outlined,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                "SELECT YOUR ANSWER",
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 20),

              // Number buttons
              Row(
                children: [
                  numberCard(firstNumber, 0),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "VS",
                      style: TextStyle(
                        color: Colors.white54,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  numberCard(secondNumber, 1),
                ],
              ),

              const SizedBox(height: 30),

              // Final result and reset button
              if (gameOver)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: correct > incorrect
                          ? Colors.greenAccent
                          : correct < incorrect
                          ? Colors.redAccent
                          : Colors.amber,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        correct > incorrect
                            ? Icons.emoji_events
                            : correct < incorrect
                            ? Icons.sentiment_dissatisfied
                            : Icons.handshake,
                        color: Colors.amber,
                        size: 55,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        resultMessage,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Correct: $correct | Incorrect: $incorrect",
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 20),
                      ButtonWidget(onPressed: resetGame),
                    ],
                  ),
                )
              else
                const Text(
                  "10 rounds to prove your skills!",
                  style: TextStyle(color: Colors.white38),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const GameApp());

class GameApp extends StatelessWidget {
  const GameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brain Tap Games',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const GameHomePage(),
    );
  }
}

class GameHomePage extends StatelessWidget {
  const GameHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Brain Tap Games')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.sports_esports,
              size: 90,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 16),
            const Text(
              'Choose a game',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizPage()),
              ),
              icon: const Icon(Icons.quiz),
              label: const Text('Quiz Game'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TapPage()),
              ),
              icon: const Icon(Icons.touch_app),
              label: const Text('Tap Game'),
            ),
          ],
        ),
      ),
    );
  }
}

class Question {
  final String text;
  final List<String> options;
  final int correctIndex;

  const Question(this.text, this.options, this.correctIndex);
}

const List<Question> questions = [
  Question('What is the capital of France?', [
    'London',
    'Paris',
    'Rome',
    'Berlin',
  ], 1),
  Question('Which planet is known as the Red Planet?', [
    'Venus',
    'Jupiter',
    'Mars',
    'Saturn',
  ], 2),
  Question('What is 15 + 27?', ['32', '42', '52', '41'], 1),
  Question('Who painted the Mona Lisa?', [
    'Van Gogh',
    'Picasso',
    'Da Vinci',
    'Rembrandt',
  ], 2),
  Question('What is the chemical symbol for water?', [
    'CO2',
    'O2',
    'H2O',
    'NaCl',
  ], 2),
  Question('How many days are there in a leap year?', [
    '365',
    '366',
    '364',
    '367',
  ], 1),
  Question('Which animal is known as the King of the Jungle?', [
    'Tiger',
    'Elephant',
    'Lion',
    'Leopard',
  ], 2),
  Question('What is the largest ocean on Earth?', [
    'Atlantic',
    'Indian',
    'Arctic',
    'Pacific',
  ], 3),
  Question('In which year did humans first land on the Moon?', [
    '1965',
    '1969',
    '1972',
    '1959',
  ], 1),
  Question('What is 9 x 8?', ['64', '72', '81', '56'], 1),
];

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  int score = 0;
  int? selected;
  bool finished = false;

  void answer(int optionIndex) {
    if (selected != null) return;
    setState(() {
      selected = optionIndex;
      if (optionIndex == questions[index].correctIndex) score++;
    });
  }

  void next() {
    setState(() {
      if (index + 1 >= questions.length) {
        finished = true;
      } else {
        index++;
        selected = null;
      }
    });
  }

  void restart() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
      finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Result')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, size: 90, color: Colors.amber),
              const SizedBox(height: 16),
              Text(
                'Your score: $score / ${questions.length}',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                score >= 8
                    ? 'Excellent!'
                    : score >= 5
                    ? 'Good job!'
                    : 'Keep practicing!',
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: restart, child: const Text('Play Again')),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to Menu'),
              ),
            ],
          ),
        ),
      );
    }

    final question = questions[index];
    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${index + 1} of ${questions.length}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(value: (index + 1) / questions.length),
            const SizedBox(height: 16),
            Text(
              'Score: $score',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              question.text,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    backgroundColor: selected == null
                        ? null
                        : i == question.correctIndex
                        ? Colors.green.shade200
                        : i == selected
                        ? Colors.red.shade200
                        : null,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () => answer(i),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            const Spacer(),
            if (selected != null)
              FilledButton(
                onPressed: next,
                child: Text(
                  index + 1 >= questions.length
                      ? 'See Result'
                      : 'Next Question',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class TapPage extends StatefulWidget {
  const TapPage({super.key});

  @override
  State<TapPage> createState() => _TapPageState();
}

class _TapPageState extends State<TapPage> {
  final Random random = Random();
  int score = 0;
  int secondsLeft = 30;
  bool running = false;
  double targetX = 0.5;
  double targetY = 0.5;
  Timer? timer;

  void start() {
    setState(() {
      score = 0;
      secondsLeft = 30;
      running = true;
      moveTarget();
    });
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        secondsLeft--;
        if (secondsLeft <= 0) {
          running = false;
          t.cancel();
        }
      });
    });
  }

  void moveTarget() {
    targetX = 0.1 + random.nextDouble() * 0.8;
    targetY = 0.1 + random.nextDouble() * 0.8;
  }

  void tapTarget() {
    if (!running) return;
    setState(() {
      score++;
      moveTarget();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tap Game')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Score: $score',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Time: ${secondsLeft}s',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(color: Colors.deepPurple.shade50),
                    if (running)
                      Positioned(
                        left: targetX * (constraints.maxWidth - 70),
                        top: targetY * (constraints.maxHeight - 70),
                        child: GestureDetector(
                          onTap: tapTarget,
                          child: Container(
                            width: 70,
                            height: 70,
                            decoration: const BoxDecoration(
                              color: Colors.deepPurple,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 36,
                            ),
                          ),
                        ),
                      )
                    else
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              secondsLeft <= 0
                                  ? 'Time up! Final score: $score'
                                  : 'Tap the star as many times as you can in 30 seconds.',
                              style: const TextStyle(fontSize: 18),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                            FilledButton(
                              onPressed: start,
                              child: Text(
                                secondsLeft <= 0 ? 'Play Again' : 'Start',
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

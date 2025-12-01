import 'package:flutter/material.dart';
import 'package:personality_test/widgets/quiz_button_style.dart';

class StartScreen extends StatelessWidget {
  final void Function() startQuiz;
  const StartScreen(this.startQuiz, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Discover Your\n Personality Type!",
            style: TextStyle(color: Colors.white, fontSize: 30),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text("💖🗺️\n📅🧠", style: TextStyle(fontSize: 40)),
          SizedBox(height: 30),
          QuizButton(
            onTap: startQuiz,
            // icon: Icons.arrow_right_alt,
            text: 'Start Test',
          ),
        ],
      ),
    );
  }
}

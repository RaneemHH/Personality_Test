import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personality_test/models/answer.dart';
import 'package:personality_test/questions_summary/calculate_personality.dart';
import 'package:personality_test/widgets/quiz_button_style.dart';
import 'package:personality_test/models/personality.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    required this.restart,
    required this.chosenAnswers,
    super.key,
  });

  final void Function() restart;
  final List<Answer> chosenAnswers;
  Personality get personality => calculatePersonality(chosenAnswers);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(40),
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "${personalityMessages[personality]}",
            style: GoogleFonts.lato(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          QuizButton(onTap: restart, icon: Icons.refresh, text: 'Restart Quiz'),
        ],
      ),
    );
  }
}

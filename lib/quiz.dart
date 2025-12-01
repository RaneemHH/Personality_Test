import 'package:personality_test/data/questions.dart';
import 'package:personality_test/models/answer.dart';
import 'package:personality_test/screens/questions_screen.dart';
import 'package:personality_test/screens/results_screen.dart';
import 'package:personality_test/screens/start_screen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  //Widget? activeScreen;
  String activeScreenName = 'start-screen';
  List<Answer> chosenAnswers = [];

  void chooseAnswer(Answer answer) {
    chosenAnswers.add(answer);
    if (chosenAnswers.length == questions.length) {
      setState(() {
        activeScreenName = 'results-screen';
      });
    }
  }

  void switchScreen() {
    setState(() {
      //activeScreen = QuestionsScreen();
      activeScreenName = 'questions-screen';
    });
  }

  void restartQuiz() {
    setState(() {
      activeScreenName = 'start-screen';
      chosenAnswers = [];
    });
  }

  // @override
  // void initState() {
  //   activeScreen = StartScreen(switchScreen);
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen = StartScreen(switchScreen);
    if (activeScreenName == 'questions-screen') {
      activeScreen = QuestionsScreen(chooseAnswer);
    }
    if (activeScreenName == 'results-screen') {
      activeScreen = ResultsScreen(
        restart: restartQuiz,
        chosenAnswers: chosenAnswers,
      );
    }
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: const Color.fromARGB(255, 44, 75, 96)),
        child: activeScreen,
        // activeScreenName == 'start-screen'
        //     ? StartScreen(switchScreen)
        //     : QuestionsScreen(),
      ),
    );
  }
}

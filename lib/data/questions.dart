import 'package:personality_test/models/quiz_question.dart';
import 'package:personality_test/models/answer.dart';
import 'package:personality_test/models/personality.dart';

const questions = [
  QuizQuestion('Q1: How do you approach a difficult decision?', [
    Answer(
      text: 'Analyze all options logically',
      personality: Personality.thinker,
    ),
    Answer(
      text: 'Go with what feels right emotionally',
      personality: Personality.feeler,
    ),
    Answer(
      text: 'Make a checklist and plan it out',
      personality: Personality.planner,
    ),
    Answer(
      text: 'Take a leap and deal with results later',
      personality: Personality.adventurer,
    ),
  ]),
  QuizQuestion('Q2: What excites you the most?', [
    Answer(text: 'Solving complex problems', personality: Personality.thinker),
    Answer(
      text: 'Connecting deeply with others',
      personality: Personality.feeler,
    ),
    Answer(
      text: 'Creating a clear path to your goals ',
      personality: Personality.planner,
    ),
    Answer(
      text: 'Exploring something new',
      personality: Personality.adventurer,
    ),
  ]),
  QuizQuestion('Q3: Which best describes your work style?', [
    Answer(
      text: 'Detail-focused and logical',
      personality: Personality.thinker,
    ),
    Answer(
      text: 'People-centered and intuitive',
      personality: Personality.feeler,
    ),
    Answer(text: 'Organized and systematic', personality: Personality.planner),
    Answer(
      text: 'Flexible and spontaneous',
      personality: Personality.adventurer,
    ),
  ]),
  QuizQuestion('Q4: How do you recharge after a long day?', [
    Answer(
      text: 'Quiet reflection or reading',
      personality: Personality.thinker,
    ),
    Answer(
      text: 'Spending time with close friends',
      personality: Personality.feeler,
    ),
    Answer(
      text: 'Planning tomorrow\'s tasks',
      personality: Personality.planner,
    ),
    Answer(
      text: 'Doing something active or exciting',
      personality: Personality.adventurer,
    ),
  ]),
  QuizQuestion('Q5: You\'re most comfortable when...', [
    Answer(text: 'Things make logical sense', personality: Personality.thinker),
    Answer(text: 'Everyone is getting along', personality: Personality.feeler),
    Answer(
      text: 'There\'s a clear structure',
      personality: Personality.planner,
    ),
    Answer(
      text: 'You\'re free to try new things',
      personality: Personality.adventurer,
    ),
  ]),
  QuizQuestion('Q6: Your biggest strength is...', [
    Answer(text: 'Thinking critically', personality: Personality.thinker),
    Answer(text: 'Empathizing with others', personality: Personality.feeler),
    Answer(text: 'Staying organized', personality: Personality.planner),
    Answer(text: 'Being adventurous', personality: Personality.adventurer),
  ]),
];

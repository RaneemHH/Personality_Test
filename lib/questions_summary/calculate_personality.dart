import 'package:personality_test/models/personality.dart';
import 'package:personality_test/models/answer.dart';

Personality calculatePersonality(List<Answer> selectedAnswers) {
  Map<Personality, int> counts = {
    Personality.thinker: 0,
    Personality.feeler: 0,
    Personality.planner: 0,
    Personality.adventurer: 0,
  };

  for (final answer in selectedAnswers) {
    counts[answer.personality] = (counts[answer.personality] ?? 0) + 1;
  }

  return counts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
}

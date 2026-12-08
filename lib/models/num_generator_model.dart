
import 'dart:math';

class NumberGeneratorModel {
  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
 int attempts = 0;

  void generateNumbers() {
    Random random = Random();

    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

void checkAnswer(int selectedNumber) {
  if (attempts >= 10) {
    return;
  }

if (selectedNumber == max(number1, number2)){    correct++;
  } else {
    incorrect++;
  }

  attempts++;

  if (attempts < 10) {
    generateNumbers();
  }
}

String getResult() {
  if (correct > incorrect) {
    return 'You Won!';
  } else {
    return 'You Lost!';
  }
}

void resetGame() {
  correct = 0;
  incorrect = 0;
  attempts = 0;

  generateNumbers();
}
}

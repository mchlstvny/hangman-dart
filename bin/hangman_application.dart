import  'dart:io';
import 'dart:math';

void main() {
  List<String> wordList = ['Banana', 'Ear', 'Apple', 'Blue', 'Destruction', 'Security', 'Cat'];

  //ambil raddom wordnya jadi lowercasse 
  var random = Random();
  String selectedWord = wordList[random.nextInt(wordList.length)].toLowerCase();
  String hiddenWord = '*' * selectedWord.length;
  var letterSpace = "";
  List<String> guessedLetters = [];
  int lives = 6;
  int score;

  stdout.writeln("Welcome to hangman, let's start playing!");

  while (lives > 0 && hiddenWord.contains('*')) {
    stdout.writeln('\nWord: $hiddenWord');
    stdout.writeln('Lives: $lives');
    stdout.writeln('Guessed Letters: ${guessedLetters.join(', ')}');
    stdout.write('Enter a letter: ');
    String? input = stdin.readLineSync();

    if (input == null || input.length != 1 || !RegExp(r'^[a-zA-Z]$').hasMatch(input)) {
      stdout.writeln('one letter at a time please, try again.');
      continue;
    }

    String guessedLetter = input.toLowerCase();

    if (guessedLetters.contains(guessedLetter)) {
      stdout.writeln('You already choose this letter, try another one.');
      continue;
    }

    guessedLetters.add(guessedLetter);

    if (selectedWord.contains(guessedLetter)) {
      for (int i = 0; i < selectedWord.length; i++) {
        if (selectedWord[i] == guessedLetter) {
          letterSpace += guessedLetter;
        } else if (hiddenWord[i] != '*') {
          letterSpace += hiddenWord[i];
        } else {
          letterSpace += '*';
        }
      }
      hiddenWord = letterSpace;
      letterSpace = '';
      stdout.writeln('Good guess!');
    } else {
      lives--;
      stdout.writeln('Wrong guess! You lost a life.');
    }  
  }

  if (hiddenWord == selectedWord) {
    stdout.writeln('\nCongratulations! You guessed the word: $selectedWord');
  } else {
    stdout.writeln('\nGame over! The word was: $selectedWord');
  }
  score = lives * 10;
  stdout.writeln('Your score: $score');
}


import 'dart:async';

import 'package:flutter/material.dart';
import 'scoreboard1.dart';

class Quiz2 extends StatefulWidget {
  const Quiz2({super.key});

  @override
  State<Quiz2> createState() => _Quiz2State();
}

class _Quiz2State extends State<Quiz2> {
  int score = 0;
  int lives = 10;
  int timerCount = 60 * 2;
  String level = "";
  late Timer timer;
  List<String> questions = [
    "1. Which of the following statements best describes cellular respiration?",
    "2. During cellular respiration, which molecule is ultimately broken down to release energy?",
    "3. Where does cellular respiration primarily occur in eukaryotic cells?",
    "4. What is the main purpose of cellular respiration?",
    "5. Which of the following is a product of cellular respiration?",
    "6. What role does oxygen play in cellular respiration?",
    "7. Which step of cellular respiration produces the most ATP molecules?",
    "8. Which organisms perform cellular respiration?",
    "9. What is the primary source of energy that drives cellular respiration?",
    "10. How does cellular respiration differ from photosynthesis?"
  ];
  List<List<String>> options = [
    [
      "It is the process of breaking down glucose to release energy.",
      "It is the process of converting sunlight into chemical energy.",
      "It is the process of synthesizing glucose from carbon dioxide.",
      "It is the process of producing oxygen from water molecules."
    ],
    ["Oxygen", "Glucose", "Carbon dioxide", "Water"],
    ["Nucleus", "Ribosomes", "Mitochondria", "Cell membrane"],
    [
      "To produce glucose",
      "To store energy in ATP molecules",
      "To release energy from glucose",
      "To convert oxygen into carbon dioxide"
    ],
    ["Glucose", "Carbon dioxide", "Water", "Oxygen"],
    [
      "It acts as a fuel for ATP synthesis.",
      "It is a waste product produced during the process.",
      "It helps break down glucose molecules.",
      "It is used to transport energy within cells."
    ],
    [
      "Glycolysis",
      "Krebs cycle",
      "Electron transport chain",
      "Pyruvate oxidation"
    ],
    [
      "Only plants",
      "Only animals",
      "Both plants and animals",
      "Neither plants nor animals"
    ],
    ["Sunlight", "Heat", "Glucose", "Water"],
    [
      "Cellular respiration produces glucose, while photosynthesis breaks it down.",
      "Cellular respiration releases energy, while photosynthesis requires energy input.",
      "Cellular respiration occurs only in plants, while photosynthesis occurs in animals.",
      "Cellular respiration converts carbon dioxide into oxygen, while photosynthesis converts oxygen into carbon dioxide."
    ]
  ];
  List<String> correctAnswers = [
    "It is the process of breaking down glucose to release energy.",
    "Glucose",
    "Mitochondria",
    "To release energy from glucose",
    "Carbon dioxide",
    "It acts as a fuel for ATP synthesis.",
    "Electron transport chain",
    "Both plants and animals",
    "Glucose",
    "Cellular respiration releases energy, while photosynthesis requires energy input"
  ];
  String? selectedAnswer;
  List<String?> selectedAnswers = [];
  int questionIndex = 0;
  bool submitClicked = false;

  @override
  void initState() {
    super.initState();
    // Initialize selectedAnswers list with null values
    selectedAnswers = List<String?>.filled(questions.length, null);
    startGame();
  }

  void startGame() {
    // Shuffle questions, options, and correctAnswers lists together
    // List<int> indices = List<int>.generate(questions.length, (index) => index);
    // indices.shuffle();
    // questions = indices.map((index) => questions[index]).toList();
    // options = indices.map((index) => options[index]).toList();
    // correctAnswers = indices.map((index) => correctAnswers[index]).toList();
    // selectedAnswers = indices.map((index) => selectedAnswers[index]).toList();
    // // Shuffle the questions list
    questionIndex = 0; // Reset question index

    // Start the timer
    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      setState(() {
        if (timerCount > 0) {
          timerCount--;
        } else {
          endGame();
        }
      });
    });
  }

  void checkAnswer() {
    if (selectedAnswer == null) {
      // Show a warning if no option is selected
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Opss!"),
            content: const Text("Please choose an option before submitting."),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
      return; // Exit the method if no option is selected
    }
    String correctAnswer = correctAnswers[questionIndex];
    selectedAnswers[questionIndex] = selectedAnswer; // Update selected answer

    if (selectedAnswer == correctAnswer) {
      // Correct answer
      setState(() {
        score++;
      });

      if (submitClicked) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.check,
                      color: Colors.green), // Green checkmark icon
                  Text(" Correct!"),
                ],
              ),
              content: const Text("You selected the correct answer!"),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      }
    } else {
      // Incorrect answer
      setState(() {
        lives--; // Decrement lives count
        if (lives <= 0) {
          // Check if lives reach zero
          endGame(); // End the game if lives reach zero
          return;
        }
      });
      if (submitClicked) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Row(
                children: [
                  Icon(Icons.clear, color: Colors.red), // Red X mark icon
                  Text(" Incorrect!"),
                ],
              ),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("You selected the wrong answer."),
                  Text("The correct answer is: $correctAnswer"),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      }
    }
    selectedAnswer = null;
    // Move to the next question if available
    if (questionIndex < 9) {
      questionIndex++;
    } else {
      endGame();
    }
  }

  void endGame() {
    // Cancel the timer
    timer.cancel();

    // Populate answeredQuestions list
    List<AnsweredQuestion> answeredQuestionsList = [];
    for (int i = 0; i < questions.length; i++) {
      String question = questions[i];
      String correctAnswer = correctAnswers[i];
      String chosenAnswer = selectedAnswers[i] ?? "Not answered";
      answeredQuestionsList.add(AnsweredQuestion(
        question: question,
        selectedAnswer: chosenAnswer, // Provide selectedAnswer parameter here
        chosenAnswer: chosenAnswer, // Provide chosenAnswer parameter here
        correctAnswer: correctAnswer,
        answeredQuestions: answeredQuestionsList,
      ));
    }

    // Navigate to the scoreboard page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ScoreBoard1(
          score: score,
          totalQuestions: questions.length,
          livesLeft: lives,
          timeLeft: timerCount,
          level: "Cellular Respiration",
          questions: questions,
          selectedAnswers: selectedAnswers,
          correctAnswers: correctAnswers,
          answeredQuestions: answeredQuestionsList,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int minutes = timerCount ~/ 60; // Calculate minutes
    int seconds = timerCount % 60; // Calculate seconds

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return WillPopScope(
        onWillPop: () async => false, // Prevent back button press
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize:
                const Size.fromHeight(30.0), // Adjust the height here
            child: AppBar(
              title: Text(
                "Cellular Respiration",
                style: TextStyle(
                  fontSize: 0.06 * screenWidth,
                  fontFamily: 'Regular',
                  color: const Color.fromARGB(255, 62, 6, 6),
                ),
              ),
              centerTitle: true,
              backgroundColor: const Color.fromARGB(255, 127, 139, 217),
            ),
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              const Image(
                image: AssetImage('images/quiz.webp'),
                fit: BoxFit.cover,
              ),
              // Score, Timer, Lives display
              Positioned(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text('Score: $score',
                            style: TextStyle(
                              fontSize: 0.0 * screenWidth,
                              fontStyle: FontStyle.italic,
                              color: const Color.fromARGB(255, 4, 241, 12),
                            )),
                      ],
                    ),
                    Column(
                      children: [
                        Text('$minutes:${seconds.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              fontSize: 0.18 * screenWidth,
                              fontFamily: 'regular',
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 194, 195, 230),
                            )),
                      ],
                    ),
                    Column(
                      children: [
                        Text('Lives: $lives',
                            style: TextStyle(
                              fontSize: 0.0 * screenWidth,
                              fontStyle: FontStyle.italic,
                              color: const Color.fromARGB(255, 238, 21, 5),
                            )),
                      ],
                    ),
                  ],
                ),
              ),
              // Question and Options display
              // Question display
              Positioned(
                child: Padding(
                  padding: const EdgeInsets.all(
                      20), // Adjust the EdgeInsets as needed
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 0.16 * screenHeight),
                      Text(
                        questions[questionIndex],
                        style: TextStyle(
                          fontSize: 0.07 * screenWidth,
                          fontFamily: 'regular',
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Options display
              Positioned(
                top: 0.41 * screenHeight, // Adjust the top position as needed
                left: 0.08 * screenWidth,
                child: SizedBox(
                  width: 0.84 * screenWidth, // Width of the container
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:
                        List.generate(options[questionIndex].length, (index) {
                      String option = options[questionIndex][index];
                      String optionLetter = String.fromCharCode(97 + index);
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedAnswer = option;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              vertical: 0.015 * screenHeight),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: selectedAnswer == option
                                  ? const Color.fromARGB(255, 246, 250,
                                      246) // Color for selected option
                                  : const Color.fromARGB(
                                      255, 255, 255, 255), // Default color
                            ),
                            borderRadius: BorderRadius.circular(0.06 *
                                screenWidth), // Adjust border radius as needed
                          ),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedAnswer = option;
                                  });
                                },
                                child: Container(
                                  width: 0.10 * screenWidth,
                                  height: 0.10 * screenWidth,
                                  decoration: BoxDecoration(
                                    color: selectedAnswer == option
                                        ? const Color.fromARGB(255, 14, 198, 14)
                                        : const Color.fromARGB(255, 255, 237,
                                            134), // Set background color based on selection
                                    border: Border.all(
                                      color: selectedAnswer == option
                                          ? const Color.fromARGB(255, 246, 250,
                                              246) // Color for selected option
                                          : const Color.fromARGB(255, 255, 255,
                                              255), // Default color
                                    ),
                                    borderRadius: BorderRadius.circular(0.06 *
                                        screenWidth), // Adjust border radius as needed
                                  ),
                                  child: Center(
                                    child: Text(
                                      optionLetter,
                                      style: TextStyle(
                                        fontSize: 0.06 * screenWidth,
                                        fontFamily: 'regular',
                                        fontWeight: selectedAnswer == option
                                            ? FontWeight
                                                .bold // FontWeight for selected option
                                            : FontWeight
                                                .normal, // Default font weight
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 0.05 * screenWidth,
                              ), // Add spacing between letters
                              Expanded(
                                // Wrap option text with Expanded
                                child: Text(
                                  // Wrap text with Expanded
                                  option,
                                  style: TextStyle(
                                    fontSize: 0.04 * screenWidth,
                                    fontFamily:
                                        'regular', // Adjust font size as needed
                                    fontWeight: selectedAnswer == option
                                        ? FontWeight
                                            .bold // FontWeight for selected option
                                        : FontWeight
                                            .normal, // Default font weight
                                    color: selectedAnswer == option
                                        ? const Color.fromARGB(
                                            255, 153, 240, 233)
                                        : const Color.fromARGB(
                                            255, 252, 249, 249),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),

              // Submit button
              Positioned(
                bottom: 0.05 * screenHeight,
                left: 0.56 * (screenWidth - 150.0),
                child: SizedBox(
                  width: 0.31 * screenWidth,
                  height: 0.06 * screenHeight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shadowColor: const Color.fromARGB(255, 242, 238, 238),
                      elevation: 7,
                      backgroundColor: const Color.fromARGB(255, 12, 8, 223),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(0.08 * screenHeight),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        submitClicked = true;
                        checkAnswer();
                      });
                    },
                    child: Text('Submit',
                        style: TextStyle(
                            fontSize: 0.05 * screenWidth,
                            color: Colors.white,
                            fontFamily: 'Regular')),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

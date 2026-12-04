import 'dart:async';
import 'package:flutter/material.dart';
import 'scoreboar.dart';

class Pre extends StatefulWidget {
  const Pre({super.key});

  @override
  State<Pre> createState() => _PreState();
}

class _PreState extends State<Pre> {
  int score = 0;
  int lives = 16;
  int timerCount = 60 * 3;
  String level = "";
  late Timer timer;
  List<String> questions = [
    "1. Which of the following is a product of photosynthesis?",
    "2. Where does photosynthesis primarily occur in plants?",
    "3. Which pigment absorbs light energy in photosynthesis?",
    "4. What is the primary function of the stomata in leaves",
    "5. During cellular respiration, glucose is broken down into:",
    "6. Where does cellular respiration take place in eukaryotic cells?",
    "7. Which stage of cellular respiration produces the most ATP?",
    "8. Which molecule is the final electron acceptor in the electron transport chain?",
    "9. How many ATP molecules are produced from one molecule of glucose during aerobic respiration?",
    "10. Which of the following organisms carries out cellular respiration?",
    "11. What type of respiration occurs in the absence of oxygen?",
    "12. What is the main purpose of fermentation in cellular respiration?",
    "13. Which of the following is NOT a product of fermentation in yeast?",
    "14. What is the net gain of ATP molecules produced during glycolysis?",
    "15. Which process converts light energy into chemical energy in photosynthesis?"
  ];
  List<List<String>> options = [
    ["Oxygen", "Carbon dioxide", "Glucose", "Water"],
    ["Roots", "Leaves", "Stems", "Flowers"],
    ["Chlorophyll", "Xanthophyll", "Carotenoid", "Anthocyanin"],
    [
      "Gas exchange",
      "Water absorption",
      "Nutrient transport",
      "Photosynthesis"
    ],
    [
      "Oxygen and water",
      "Carbon dioxide and water",
      "Glucose and oxygen",
      "Carbon dioxide and oxygen"
    ],
    ["Nucleus", "Cytoplasm", "Mitochondria", "Endoplasmic reticulum"],
    [
      "Glycolysis",
      "Citric acid cycle (Krebs cycle)",
      "Electron transport chain",
      "Fermentation"
    ],
    ["Oxygen", "Carbon dioxide", "NADH", "FADH2"],
    ["2", "4", "36", "38"],
    [
      "Plants only",
      "Animals only",
      "Both plants and animals",
      "Neither plants nor animals"
    ],
    [
      "Aerobic respiration",
      "Anaerobic respiration",
      "Photosynthetic respiration",
      "Oxidative respiration"
    ],
    [
      "To produce ATP",
      "To produce alcohol",
      "To regenerate NAD+",
      "To produce carbon dioxide"
    ],
    ["Ethanol", "Carbon dioxide", "Oxygen", "ATP"],
    ["2 ATP", "4 ATP", "36 ATP", "38 ATP"],
    [
      "Calvin cycle",
      "Electron transport chain",
      "Photosystem II",
      "Photosystem I"
    ]
  ];
  List<String> correctAnswers = [
    "Oxygen",
    "Leaves",
    "Chlorophyll",
    "Gas exchange",
    "Carbon dioxide and water",
    "Mitochondria",
    "Electron transport chain",
    "Oxygen",
    "36",
    "Both plants and animals",
    "Anaerobic respiration",
    "To regenerate NAD+",
    "Oxygen",
    "2 ATP",
    "Photosystem I"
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
    // Shuffle the questions list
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
    if (questionIndex < 14) {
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
        builder: (context) => ScoreBoar(
          score: score,
          totalQuestions: questions.length,
          livesLeft: lives,
          timeLeft: timerCount,
          level: "Pre Test",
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
                "Pre Test",
                style: TextStyle(
                  fontSize: 0.06 * screenWidth,
                  fontFamily: 'Regular',
                  color: const Color.fromARGB(255, 62, 6, 6),
                ),
              ),
              centerTitle: true,
              backgroundColor: const Color.fromARGB(255, 20, 107, 75),
            ),
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              // Background image
              const Image(
                image: AssetImage('images/quiz5.jpg'),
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
                              color: const Color.fromARGB(255, 125, 128, 216),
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
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: 'regular'),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Options display
              Positioned(
                top: 0.43 * screenHeight, // Adjust the top position as needed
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
                      elevation: 5,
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

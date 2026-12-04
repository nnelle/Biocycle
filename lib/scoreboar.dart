import 'package:flutter/material.dart';
import 'menu1.dart';
// import 'pre.dart';

class AnsweredQuestion {
  final String question;
  final String selectedAnswer;
  final String chosenAnswer;
  final String correctAnswer;
  final List<AnsweredQuestion> answeredQuestions;

  AnsweredQuestion({
    required this.question,
    required this.selectedAnswer,
    required this.chosenAnswer,
    required this.correctAnswer,
    required this.answeredQuestions,
  });
}

class ScoreBoar extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int livesLeft;
  final int timeLeft;
  final String level;
  final List<String> questions;
  final List<String?> selectedAnswers;
  final List<String> correctAnswers;

  final List<AnsweredQuestion> answeredQuestions;
  // Add this

  const ScoreBoar({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.livesLeft,
    required this.timeLeft,
    required this.level,
    required this.questions,
    required this.selectedAnswers,
    required this.correctAnswers,
    required this.answeredQuestions, // Add this
  });

  void navigateToLevel(BuildContext context) {
    if (level == "Pre Test") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Menu1()),
      );
      // } else if (level == "Photosynthesis") {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (context) => const Quiz1()),
      //   );
      // } else if (level == "Cellular Respiration") {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (context) => const Quiz2()),
      //   );
      // } else {
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => const Post()),
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // int minutes = timeLeft ~/ 60; // Calculate minutes
    // int seconds = timeLeft % 60; // Calculate seconds

    // int displayedLives = livesLeft <= 0 ? 0 : livesLeft;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(30.0), // Adjust the height here
        child: AppBar(
          title: Text(
            "ScoreBoard",
            style: TextStyle(
              fontSize: 0.06 * screenWidth,
              fontFamily: 'Regular',
              color: const Color.fromARGB(255, 62, 6, 6),
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 73, 218, 63),
        ),
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'images/titlegat7.jpg', // Replace with your background image path
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Container(
              margin: EdgeInsets.fromLTRB(
                0.07 * screenWidth, // Adjusted left margin
                0.03 * screenHeight, // Adjusted top margin
                0.07 * screenWidth, // Adjusted right margin
                0.1 * screenHeight, // Adjusted bottom margin
              ),
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 7, 132, 5).withOpacity(.4),
                    spreadRadius: 5,
                    blurRadius: 5,
                    offset: const Offset(-3, 3),
                  ),
                ],
                borderRadius: BorderRadius.circular(25.0),
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 230, 236, 238).withOpacity(0.8),
                    const Color.fromARGB(255, 116, 184, 236),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 1.0],
                ),
                border: Border.all(
                  color: const Color.fromARGB(255, 249, 247, 251),
                  width: 3,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ' $level',
                    style: TextStyle(
                        fontSize: 0.050 * screenWidth, // Responsive font size
                        fontWeight: FontWeight.bold,
                        fontFamily: 'regular',
                        color: const Color.fromARGB(255, 73, 73, 71)),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          Text(
                            'Correct Answers: $score',
                            style: TextStyle(
                              fontSize: 0.035 * screenWidth,
                              fontFamily: 'regular',
                              color: const Color.fromARGB(
                                  255, 3, 98, 71), // Responsive font size
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Total Questions: ${answeredQuestions.length}',
                            style: TextStyle(
                              fontSize: 0.035 * screenWidth,
                              fontFamily: 'regular',
                              color: const Color.fromARGB(
                                  255, 34, 4, 89), // Responsive font size
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          // const SizedBox(height: 10),
                          // Text(
                          //   'Lives left: $displayedLives',
                          //   style: TextStyle(
                          //     fontSize:
                          //         0.025 * screenWidth, // Responsive font size
                          //     fontStyle: FontStyle.italic,
                          //   ),
                          // ),
                          // const SizedBox(height: 10),
                          // Text(
                          //   'Time left: $minutes:${seconds.toString().padLeft(2, '0')}',
                          //   style: TextStyle(
                          //     fontSize:
                          //         0.025 * screenWidth, // Responsive font size
                          //     fontStyle: FontStyle.italic,
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: answeredQuestions.length,
                      itemBuilder: (context, index) {
                        final answeredQuestion = answeredQuestions[index];

                        final selectedAnswer = selectedAnswers[index];

                        return Center(
                          child: ListTile(
                            title: Text(
                              answeredQuestion.question,
                              style: TextStyle(
                                  fontSize: 0.030 *
                                      screenWidth), // Responsive font size
                              textAlign: TextAlign.center,
                            ),
                            subtitle: Text(
                              'Selected: $selectedAnswer, \nCorrect Answer: ${answeredQuestion.correctAnswer}',
                              style: TextStyle(
                                  fontSize: 0.030 *
                                      screenWidth, // Responsive font size
                                  color: const Color.fromARGB(255, 74, 5, 103)),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Buttons at the bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 5,
            child: Padding(
              padding: EdgeInsets.all(0.02 * screenWidth), // Responsive padding
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 0.65 * screenHeight),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(
                              milliseconds: 400), // Set the transition duration
                          pageBuilder:
                              (context, animation, secondaryAnimation) {
                            return const Menu1();
                          },
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            const begin = Offset(0.0, 1.0);
                            const end = Offset.zero;
                            const curve = Curves.ease;
                            var tween = Tween(begin: begin, end: end)
                                .chain(CurveTween(curve: curve));
                            var offsetAnimation = animation.drive(tween);
                            return SlideTransition(
                              position: offsetAnimation,
                              child: child,
                            );
                          },
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(
                          255, 3, 28, 155), // Set the button color here
                      padding: EdgeInsets.all(0.0 * screenHeight),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(0.01 * screenHeight),
                      child: Text(
                        'Back to Menu',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 245, 245, 244),
                          fontFamily: 'Regular',
                          fontSize: 0.027 * screenHeight, // Text size
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

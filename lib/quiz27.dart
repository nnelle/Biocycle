import 'package:flutter/material.dart';
import 'quiz26.dart';
import 'quiz28.dart';
import 'menu2.dart';
import 'package:video_player/video_player.dart';
import 'package:logger/logger.dart';

class Quiz27 extends StatefulWidget {
  const Quiz27({super.key});

  @override
  _Quiz27State createState() => _Quiz27State();
}

class _Quiz27State extends State<Quiz27> {
  late VideoPlayerController _controller;
  bool _isControllerInitialized = false;
  final Logger _logger = Logger();

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(
      'images/The-Krebs-Cycle-Explained-Aerobic-Respir_2.mp4',
    )..initialize().then((_) {
        setState(() {
          _isControllerInitialized = true;
        });
      }).catchError((error) {
        _logger.e('Error initializing video player: $error');
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(30.0), // Adjust the height here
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
          backgroundColor: const Color.fromARGB(255, 146, 208, 141),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/backimage8.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              // Video player widget
              if (_isControllerInitialized)
                Positioned(
                  bottom: screenHeight * 0.144,
                  left: 41,
                  child: SizedBox(
                    height: 0.22 * screenHeight,
                    width: 0.7999 * screenWidth,
                    child: AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                )
              else
                const CircularProgressIndicator(),
              // Play button overlay
              Positioned(
                bottom: screenHeight * 0.03, // Adjust position
                left: screenWidth * 0.02, // Adjust position
                child: GestureDetector(
                  onTap: () {
                    if (_controller.value.isPlaying) {
                      _controller.pause();
                    } else {
                      _controller.play();
                    }
                  },
                  child: Icon(
                    _controller.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    size: 58 * screenHeight / 896, // Responsive size
                    color: const Color.fromARGB(255, 188, 14, 14),
                  ),
                ),
              ),
              // Back, Menu, Next buttons
              Positioned(
                bottom: screenHeight * 0.03,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        // Navigate to the previous screen
                        Navigator.of(context).push(
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                                milliseconds:
                                    600), // Set the transition duration
                            pageBuilder:
                                (context, animation, secondaryAnimation) {
                              return const Quiz26();
                            },
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              const begin = Offset(-1.0, 1.0);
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
                            255, 208, 244, 231), // Set the button color here
                        padding: EdgeInsets.all(0.0 * screenHeight),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(0.01 * screenHeight),
                        child: Icon(
                          Icons.arrow_back,
                          color: const Color.fromARGB(255, 116, 115, 48),
                          size: 0.05 * screenHeight, // Icon size
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                                milliseconds:
                                    600), // Set the transition duration
                            pageBuilder:
                                (context, animation, secondaryAnimation) {
                              return const Menu2();
                            },
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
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
                            255, 72, 119, 238), // Set the button color here
                        padding: EdgeInsets.all(0.0 * screenHeight),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              10.0), // Adjust the border radius as needed
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(0.01 * screenHeight),
                        child: Icon(
                          Icons.menu,
                          color: const Color.fromARGB(255, 241, 241, 144),
                          size: 0.05 * screenHeight, // Icon size
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                                milliseconds:
                                    600), // Set the transition duration
                            pageBuilder:
                                (context, animation, secondaryAnimation) {
                              return const Quiz28();
                            },
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              const begin = Offset(1.0, 1.0);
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
                            255, 208, 244, 231), // Set the button color here
                        padding: EdgeInsets.all(0.0 * screenHeight),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(0.01 * screenHeight),
                        child: Icon(
                          Icons.arrow_forward,
                          color: const Color.fromARGB(255, 116, 115, 48),
                          size: 0.05 * screenHeight, // Icon size
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

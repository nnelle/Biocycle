import 'package:flutter/material.dart';
import 'quiz22.dart';
import 'quiz20.dart';
import 'menu2.dart';

class Quiz21 extends StatelessWidget {
  const Quiz21({super.key});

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
            image: AssetImage(
                "images/backimage2.jpg"), // Replace with your image path
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.all(0.04 * screenHeight),
                child: Text(
                  '',
                  style: TextStyle(
                    fontSize: 0.035 * screenHeight,
                    fontFamily: 'Regular',
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 10, 10, 10),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.1 * screenWidth),
                child: Text(
                  "",
                  style: TextStyle(
                    fontSize: 0.028 * screenHeight,
                    fontFamily: 'Regular',
                    color: const Color.fromARGB(255, 33, 2, 47),
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              SizedBox(height: 0.63 * screenHeight),
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center, // Align buttons at the center
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Add onPressed function for back button
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(
                              milliseconds: 600), // Set the transition duration
                          pageBuilder:
                              (context, animation, secondaryAnimation) {
                            return const Quiz20();
                          },
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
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
                  SizedBox(
                      width: 0.03 * screenWidth), // Add spacing between buttons
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(
                              milliseconds: 600), // Set the transition duration
                          pageBuilder:
                              (context, animation, secondaryAnimation) {
                            return const Menu2();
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
                  SizedBox(
                      width: 0.03 * screenWidth), // Add spacing between buttons
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(
                              milliseconds: 600), // Set the transition duration
                          pageBuilder:
                              (context, animation, secondaryAnimation) {
                            return const Quiz22();
                          },
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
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
            ],
          ),
        ),
      ),
    );
  }
}

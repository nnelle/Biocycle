import 'package:flutter/material.dart';
import 'menu.dart';

class Main2 extends StatelessWidget {
  const Main2({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(30.0), // Adjust the height here
        child: AppBar(
          title: Text(
            "Biocycle",
            style: TextStyle(
              fontSize: 0.06 * screenWidth,
              fontFamily: 'Regular',
              color: const Color.fromARGB(255, 62, 6, 6),
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 204, 150, 3),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                "images/titletag6.jpg"), // Replace with your image path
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
                    fontSize: 0.030 * screenHeight,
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
                    fontSize: 0.020 * screenHeight,
                    fontFamily: 'Regular',
                    color: const Color.fromARGB(255, 33, 2, 47),
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
              SizedBox(
                height: 0.62 * screenHeight,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      transitionDuration: const Duration(
                          milliseconds: 400), // Set the transition duration
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return const Menu();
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
                      255, 25, 237, 159), // Set the button color here
                  padding: EdgeInsets.all(0.0 * screenHeight),
                ),
                child: Padding(
                  padding: EdgeInsets.all(0.01 * screenHeight),
                  child: Text(
                    'START',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 116, 115, 48),
                      fontFamily: 'regular',
                      fontSize: 0.08 * screenWidth, // Text size
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'main2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image:
                AssetImage("images/home0.jpg"), // Replace with your image path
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
                height: 0.6 * screenHeight,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      transitionDuration: const Duration(
                          milliseconds: 400), // Set the transition duration
                      pageBuilder: (context, animation, secondaryAnimation) {
                        return const Main2();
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
                    'Open',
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

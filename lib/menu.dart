import 'package:flutter/material.dart';
import 'pre.dart';
// import 'quiz11.dart';
// import 'quiz20.dart';
// import 'post.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(30.0), // Adjust the height here
        child: AppBar(
          title: Text(
            "BIOCYCLE",
            style: TextStyle(
              fontSize: 0.06 * screenWidth,
              fontFamily: 'regular',
              color: const Color.fromARGB(255, 62, 6, 6),
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 83, 187, 81),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Image(
            image: AssetImage('images/menu.jpg'),
            fit: BoxFit.cover,
          ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 0),
                const Text(
                  '',
                  style: TextStyle(
                      fontSize: 30.0,
                      fontFamily: 'Regular',
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 43, 7, 135)),
                ),
                const SizedBox(height: 0),
                const Text(
                  ' ',
                  style: TextStyle(
                    color: Color.fromARGB(255, 12, 2, 2),
                    fontSize: 34.0,
                    fontFamily: 'Regular',
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 0),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                                milliseconds:
                                    300), // Set the transition duration
                            pageBuilder:
                                (context, animation, secondaryAnimation) {
                              return const Pre();
                            },
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0);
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
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10.0, vertical: 0.0),
                        child: Image.asset(
                          'images/button1.png', // Replace with your image asset path
                          width: 220.0,
                          height: 70.0,
                        ),
                      ),
                    ),
                    // InkWell(
                    //   onTap: () {
                    //     Navigator.of(context).push(
                    //       PageRouteBuilder(
                    //         transitionDuration: const Duration(
                    //             milliseconds:
                    //                 300), // Set the transition duration
                    //         pageBuilder:
                    //             (context, animation, secondaryAnimation) {
                    //           return const Quiz11();
                    //         },
                    //         transitionsBuilder: (context, animation,
                    //             secondaryAnimation, child) {
                    //           const begin = Offset(1.0, 0.0);
                    //           const end = Offset.zero;
                    //           const curve = Curves.ease;
                    //           var tween = Tween(begin: begin, end: end)
                    //               .chain(CurveTween(curve: curve));
                    //           var offsetAnimation = animation.drive(tween);
                    //           return SlideTransition(
                    //             position: offsetAnimation,
                    //             child: child,
                    //           );
                    //         },
                    //       ),
                    //     );
                    //   },
                    //   child: Container(
                    //     margin: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 10.0, vertical: 0.0),
                    //     child: Image.asset(
                    //       'images/button2.0.png', // Replace with your image asset path
                    //       width: 220.0,
                    //       height: 70.0,
                    //     ),
                    //   ),
                    // ),
                    // InkWell(
                    //   onTap: () {
                    //     Navigator.of(context).push(
                    //       PageRouteBuilder(
                    //         transitionDuration: const Duration(
                    //             milliseconds:
                    //                 300), // Set the transition duration
                    //         pageBuilder:
                    //             (context, animation, secondaryAnimation) {
                    //           return const Quiz20();
                    //         },
                    //         transitionsBuilder: (context, animation,
                    //             secondaryAnimation, child) {
                    //           const begin = Offset(1.0, 0.0);
                    //           const end = Offset.zero;
                    //           const curve = Curves.ease;
                    //           var tween = Tween(begin: begin, end: end)
                    //               .chain(CurveTween(curve: curve));
                    //           var offsetAnimation = animation.drive(tween);
                    //           return SlideTransition(
                    //             position: offsetAnimation,
                    //             child: child,
                    //           );
                    //         },
                    //       ),
                    //     );
                    //   },
                    //   child: Container(
                    //     margin: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 10.0, vertical: 0.0),
                    //     child: Image.asset(
                    //       'images/button3.0.png', // Replace with your image asset path
                    //       width: 220.0,
                    //       height: 70.0,
                    //     ),
                    //   ),
                    // ),
                    // InkWell(
                    //   onTap: () {
                    //     Navigator.of(context).push(
                    //       PageRouteBuilder(
                    //         transitionDuration: const Duration(
                    //             milliseconds:
                    //                 300), // Set the transition duration
                    //         pageBuilder:
                    //             (context, animation, secondaryAnimation) {
                    //           return const Post();
                    //         },
                    //         transitionsBuilder: (context, animation,
                    //             secondaryAnimation, child) {
                    //           const begin = Offset(1.0, 0.0);
                    //           const end = Offset.zero;
                    //           const curve = Curves.ease;
                    //           var tween = Tween(begin: begin, end: end)
                    //               .chain(CurveTween(curve: curve));
                    //           var offsetAnimation = animation.drive(tween);
                    //           return SlideTransition(
                    //             position: offsetAnimation,
                    //             child: child,
                    //           );
                    //         },
                    //       ),
                    //     );
                    //   },
                    //   child: Container(
                    //     margin: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 0.0),
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 10.0, vertical: 0.0),
                    //     child: Image.asset(
                    //       'images/button4.png', // Replace with your image asset path
                    //       width: 220.0,
                    //       height: 70.0,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

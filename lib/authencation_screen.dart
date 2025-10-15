import 'package:flutter/material.dart';

class AuthencationScreen extends StatefulWidget {
  @override
  _AuthencationScreenState createState() => _AuthencationScreenState();
}

class _AuthencationScreenState extends State<AuthencationScreen> {
  List<String> otpValues = ['', '', '', ''];
  int currentIndex = 0;

  // Method to handle keypad presses
  void handleKeyPress(String key) {
    setState(() {
      if (key == 'backspace') {
        // Handle backspace
        if (currentIndex > 0) {
          currentIndex--;
          otpValues[currentIndex] = '';
        }
      } else if (key.isNotEmpty && currentIndex < 4) {
        // Handle number input
        otpValues[currentIndex] = key;
        if (currentIndex < 4) {
          currentIndex++;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Builder(builder: (context) {
        double screenWidth = MediaQuery.of(context).size.width;
        double screenHeight = MediaQuery.of(context).size.height;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                Container(
                  width: screenWidth,
                  height: screenHeight * 0.5,
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Text(
                        'Authentication',
                        style: TextStyle(
                          fontSize: 24,
                          color: Color(0xFFffc914),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Please enter the OTP Code that we sent to your \nregistered email address',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                        textAlign: TextAlign.center,
                      ),
                      RichText(
                        textAlign: TextAlign.center, // 🧭 centers the text
                        text: TextSpan(
                          text: 'dell*****@gmail.com', // ✉️ your full text
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly, // even spacing
                        children: List.generate(4, (index) {
                          return Container(
                            width: (screenWidth - 48) / 4 - 20,
                            height: (screenWidth - 48) / 4 - 20,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey, width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              otpValues[index], // Display the entered OTP digit
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                          );
                        }),
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          print('Resend Code');
                        },
                        child: Text(
                          'Resend Code', // ✉️ your full text
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: screenWidth,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          'Note: Never share your MPIN and OTP with anyone!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 10),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 10.0),
                            child: GridView.count(
                              crossAxisCount: 3, // 3 columns
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              childAspectRatio:
                                  1.7, // Makes buttons more oval-shaped
                              children: [
                                '1',
                                '2',
                                '3',
                                '4',
                                '5',
                                '6',
                                '7',
                                '8',
                                '9',
                                '',
                                '0',
                                'backspace'
                              ].map((key) {
                                // Empty space (bottom left)
                                if (key.isEmpty) {
                                  return SizedBox.shrink();
                                }

                                // Build button for numbers and backspace
                                return GestureDetector(
                                  onTap: () => handleKeyPress(key),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(
                                          0xFFfff7d6), // Light yellow color
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    alignment: Alignment.center,
                                    child: key == 'backspace'
                                        ? Icon(
                                            Icons.backspace_outlined,
                                            size: 28,
                                            color: Colors.black,
                                          )
                                        : Text(
                                            key,
                                            style: TextStyle(
                                              fontSize: 28,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black,
                                            ),
                                          ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

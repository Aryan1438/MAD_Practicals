import 'package:flutter/material.dart';
import 'alphabet.dart';
import 'numbers.dart';

void main() {
  runApp(const MaterialApp(home: MainApp()));
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Alphabet()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Numbers()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Practical - 1",
          style: TextStyle(
            color: Color(0xFFFFD700),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Color(0xFF000000),
        elevation: 8,
        shadowColor: Color(0xFFFFD700).withOpacity(0.3),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF000000),
              Color(0xFF1a1a1a),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
              "23CS057",
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontSize: 56,
                fontWeight: FontWeight.w900,
                fontFamily: 'Montserrat',
                letterSpacing: 8.0,
                shadows: [
                Shadow(
                  offset: Offset(3.0, 3.0),
                  blurRadius: 12.0,
                  color: Color(0xFF000000),
                ),
                Shadow(
                  offset: Offset(-1.0, -1.0),
                  blurRadius: 6.0,
                  color: Color(0xFFFFD700).withOpacity(0.3),
                ),
                ],
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFFFFD700),
                decorationThickness: 4.0,
              ),
              textAlign: TextAlign.center,
              ),
              SizedBox(height: 18),
              Text(
              "Aryan Patel",
              style: TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 36,
                fontWeight: FontWeight.w700,
                fontFamily: 'Montserrat',
                letterSpacing: 3.0,
                shadows: [
                Shadow(
                  offset: Offset(2.0, 2.0),
                  blurRadius: 8.0,
                  color: Color(0xFF000000),
                ),
                Shadow(
                  offset: Offset(-1.0, -1.0),
                  blurRadius: 4.0,
                  color: Color(0xFFFFD700).withOpacity(0.2),
                ),
                ],
              ),
              textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF000000),
        selectedItemColor: Color(0xFFFFD700),
        unselectedItemColor: Color(0xFF808080),
        elevation: 12,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.abc), label: 'Alphabets'),
          BottomNavigationBarItem(icon: Icon(Icons.numbers), label: 'Numbers'),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'main.dart';
import 'numbers.dart';

class Alphabet extends StatefulWidget {
  const Alphabet({super.key});

  @override
  State<Alphabet> createState() => _AlphabetState();
}

class _AlphabetState extends State<Alphabet> {
  int _selectedIndex = 1;
  final player = AudioPlayer();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainApp()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Numbers()),
      );
    }
  }

  void playSound(String letter) async {
    await player.play(AssetSource('sounds/$letter.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Alphabets", 
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFFFFD700),
            fontSize: 22,
          )
        ),
        backgroundColor: Color(0xFF000000),
        foregroundColor: Color(0xFFFFD700),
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
          child: GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            shrinkWrap: true,
            children: List.generate(26, (index) {
              String letter = String.fromCharCode(65 + index);
              return ElevatedButton(
                onPressed: () {
                  playSound(letter);
                },
                style: ButtonStyle(
                  foregroundColor: WidgetStatePropertyAll(Color(0xFFFFD700)),
                  backgroundColor: WidgetStatePropertyAll(Color(0xFF000000)),
                  textStyle: WidgetStatePropertyAll(TextStyle(
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  )),
                  elevation: WidgetStatePropertyAll(8),
                  shadowColor: WidgetStatePropertyAll(Color(0xFFFFD700).withOpacity(0.3)),
                  shape: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.pressed)) {
                      return CircleBorder(
                        side: BorderSide(color: Color(0xFFFFD700), width: 4),
                      );
                    }
                    return CircleBorder(
                      side: BorderSide(color: Color(0xFF808080), width: 2),
                    );
                  }),
                ),
                child: Text(letter),
              );
            }),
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

import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(home: Calculator()));
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  int? num;
  int? number1;
  int? number2;
  int? res;
  String? operation;

  void setNumber1(int number) {
    setState(() {
      number1 = number;
    });
  }

  void setNumber2(int number) {
    setState(() {
      number2 = number;
    });
  }

  void setOperator(String oprator) {
    setState(() {
      operation = oprator;
    });
  }

  void getRes() {
    setState(() {
      switch (operation) {
        case "+":
          res = number1! + number2!;
          break;
        case "-":
          res = number1! - number2!;
          break;
        case "*":
          res = number1! * number2!;
          break;
        case "/":
          if (number2 != 0) {
            res = number1! ~/ number2!;
          } else {
            res = null; // or handle divide by zero as needed
          }
          break;
        case "%":
          if (number2 != 0) {
            res = number1! % number2!;
          } else {
            res = null;
          }
          break;
        default:
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Calculator",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Color(0xFFFFD700),
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: Color(0xFF000000),
        elevation: 12,
        shadowColor: Color(0xFFFFD700).withOpacity(0.3),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF000000),
              Color(0xFF1a1a1a),
              Color(0xFF2d2d2d),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                // Display area
                Expanded(
                  flex: 2,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(24),
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Color(0xFF000000),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Color(0xFFFFD700).withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFFFFD700).withOpacity(0.1),
                          blurRadius: 15,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          res != null
                              ? "$number1 $operation $number2 = $res"
                              : (number1 != null &&
                                    operation != null &&
                                    number2 != null)
                              ? "$number1 $operation $number2"
                              : (number1 != null && operation != null)
                              ? "$number1 $operation"
                              : (number1 != null)
                              ? "$number1"
                              : "0",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w300,
                            color: Color(0xFFFFFFFF).withOpacity(0.7),
                            letterSpacing: 1,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        SizedBox(height: 8),
                        Text(
                          res != null ? "$res" : (number2 ?? number1 ?? 0).toString(),
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFFD700),
                            letterSpacing: 2,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                ),
                // Buttons area
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                    // Number buttons
                    Expanded(
                      child: Row(
                        children: [
                          for (var i = 1; i <= 3; i++)
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(6),
                                child: _buildNumberButton(i.toString(), () {
                                  if (operation == null) {
                                    setNumber1(((number1 ?? 0) * 10) + i);
                                  } else {
                                    setNumber2(((number2 ?? 0) * 10) + i);
                                  }
                                }),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          for (var i = 4; i <= 6; i++)
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(6),
                                child: _buildNumberButton(i.toString(), () {
                                  if (operation == null) {
                                    setNumber1(((number1 ?? 0) * 10) + i);
                                  } else {
                                    setNumber2(((number2 ?? 0) * 10) + i);
                                  }
                                }),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          for (var i = 7; i <= 9; i++)
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(6),
                                child: _buildNumberButton(i.toString(), () {
                                  if (operation == null) {
                                    setNumber1(((number1 ?? 0) * 10) + i);
                                  } else {
                                    setNumber2(((number2 ?? 0) * 10) + i);
                                  }
                                }),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(6),
                              child: _buildNumberButton("0", () {
                                if (operation == null) {
                                  setNumber1(((number1 ?? 0) * 10));
                                } else {
                                  setNumber2(((number2 ?? 0) * 10));
                                }
                              }),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(6),
                              child: _buildOperatorButton("C", () {
                                setState(() {
                                  number1 = null;
                                  number2 = null;
                                  operation = null;
                                  res = null;
                                });
                              }, isSpecial: true),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(6),
                              child: _buildOperatorButton("=", () {
                                getRes();
                              }, isEquals: true),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Operator buttons
                    Expanded(
                      child: Row(
                        children: [
                          for (var op in ['+', '-', '*', '/', '%'])
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(6),
                                child: _buildOperatorButton(op, () {
                                  if (number1 != null && operation == null) {
                                    setOperator(op);
                                  }
                                }),
                              ),
                            ),
                        ],
                      ),
                    ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNumberButton(String text, VoidCallback onPressed) {
    return Container(
      height: 70,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF2d2d2d),
          foregroundColor: Color(0xFFFFFFFF),
          elevation: 8,
          shadowColor: Color(0xFFFFFFFF).withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Color(0xFF404040),
              width: 1,
            ),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildOperatorButton(String text, VoidCallback onPressed, {bool isSpecial = false, bool isEquals = false}) {
    Color backgroundColor;
    Color textColor;
    Color shadowColor;
    
    if (isEquals) {
      backgroundColor = Color(0xFFFFD700);
      textColor = Color(0xFF000000);
      shadowColor = Color(0xFFFFD700);
    } else if (isSpecial) {
      backgroundColor = Color(0xFFFF4444);
      textColor = Color(0xFFFFFFFF);
      shadowColor = Color(0xFFFF4444);
    } else {
      backgroundColor = Color(0xFF404040);
      textColor = Color(0xFFFFD700);
      shadowColor = Color(0xFFFFD700);
    }
    
    return Container(
      height: 70,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 10,
          shadowColor: shadowColor.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: shadowColor.withOpacity(0.5),
              width: 2,
            ),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}

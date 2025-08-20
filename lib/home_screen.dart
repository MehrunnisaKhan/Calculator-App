import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

import 'Components/My_Buttton.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  var userInput = '';
  var answer = '';

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Calculator',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          backgroundColor: Colors.black,
        ),
        backgroundColor: Colors.black,
        body: Center(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,

                          children: [
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Text(
                                userInput.toString(),
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              answer.toString(),
                              style: TextStyle(
                                fontSize: 28,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            MyButton(
                              title: 'AC',
                              onPress: () {
                                userInput = '';
                                answer = '';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '+/-',
                              onPress: () {
                                userInput += '+/-';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '%',
                              onPress: () {
                                userInput += '%';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '/',
                              onPress: () {
                                userInput += '/';
                                setState(() {});
                              },
                              color: Color(0xffffa00a),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),

                        Row(
                          children: [
                            MyButton(
                              title: '7',
                              onPress: () {
                                userInput += '7';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '8',
                              onPress: () {
                                userInput += '8';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '9',
                              onPress: () {
                                userInput += '9';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '*',
                              onPress: () {
                                userInput += '*';
                                setState(() {});
                              },
                              color: Color(0xffffa00a),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),

                        Row(
                          children: [
                            MyButton(
                              title: '4',
                              onPress: () {
                                userInput += '4';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '5',
                              onPress: () {
                                userInput += '5';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '6',
                              onPress: () {
                                userInput += '6';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '-',
                              onPress: () {
                                userInput += '-';
                                setState(() {});
                              },
                              color: Color(0xffffa00a),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),

                        Row(
                          children: [
                            MyButton(
                              title: '1',
                              onPress: () {
                                userInput += '1';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '2',
                              onPress: () {
                                userInput += '2';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '3',
                              onPress: () {
                                userInput += '3';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '+',
                              onPress: () {
                                userInput += '+';
                                setState(() {});
                              },
                              color: Color(0xffffa00a),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),
                        Row(
                          children: [
                            MyButton(
                              title: '0',
                              onPress: () {
                                userInput += '0';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '.',
                              onPress: () {
                                userInput += '.';
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: 'DEL',
                              onPress: () {
                                userInput = userInput.substring(
                                  0,
                                  userInput.length - 1,
                                );
                                setState(() {});
                              },
                            ),
                            SizedBox(width: 10),
                            MyButton(
                              title: '=',
                              onPress: () {
                                equalPress();
                                setState(() {});
                              },
                              color: Color(0xffffa00a),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void equalPress() {
    String finalUserInput = userInput;
    finalUserInput = userInput.replaceAll('x', '*');
    Parser p = Parser();
    Expression expression = p.parse(userInput);
    ContextModel contextModel = ContextModel();

    double eval = expression.evaluate(EvaluationType.REAL, contextModel);
    answer = eval.toString();
  }
}

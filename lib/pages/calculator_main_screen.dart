import 'package:calculo/constants/calculator_buttons.dart';
import 'package:calculo/pages/dev_desc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorMainScreen extends StatefulWidget {
  const CalculatorMainScreen({super.key});

  @override
  State<CalculatorMainScreen> createState() => _CalculatorMainScreenState();
}

class _CalculatorMainScreenState extends State<CalculatorMainScreen> {
  String screen = "0";
  bool isOneCalculationComplete =
      false; // Is the current number a final answer?

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        elevation: 5,
        title: Text(
          "Calculo",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Colors.deepPurple[100],
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[400],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 400,
          ), // Standard phone width
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.deepPurple[400],
                    ),
                    child: Align(
                      alignment: AlignmentGeometry.bottomRight,
                      child: Text(
                        screen,
                        overflow: TextOverflow.clip,
                        style: TextStyle(
                          fontSize: screen.length > 10 ? 60 : 90,
                          color: Colors.deepPurple[100],
                        ),
                      ),
                    ),
                  ),
                ),

                Container(
                  margin: EdgeInsets.all(8),
                  height: 400.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 8.w, // Gap between columns
                      mainAxisSpacing: 8.h, // Gap between rows
                      childAspectRatio: 1.0,
                    ),
                    itemCount: textButtons.length,

                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Material(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(16),
                            side: BorderSide(color: Colors.deepPurple),
                          ),
                          color: Colors.deepPurple[400],
                          child: InkWell(
                            borderRadius: BorderRadius.circular(
                              16,
                            ), // Match your Material shape!
                            onTap: () {
                              setState(() {
                                switch (textButtons[index]) {
                                  case "=":
                                    String finalInput = screen
                                        .replaceAll('×', '*')
                                        .replaceAll('÷', '/')
                                        .replaceAll('%', '/100');

                                    try {
                                      // 1. Create the Parser
                                      Parser p = Parser();

                                      // 2. Parse the expression (Modern syntax)
                                      Expression exp = p.parse(finalInput);

                                      // 3. Evaluate (Modern syntax uses ContextModel directly)
                                      ContextModel cm = ContextModel();
                                      double eval = exp.evaluate(
                                        EvaluationType.REAL,
                                        cm,
                                      );

                                      setState(() {
                                        // Clean up the .0 if it's a whole number
                                        screen = (eval % 1 == 0)
                                            ? eval.toInt().toString()
                                            : eval.toStringAsFixed(4);
                                        isOneCalculationComplete = true;
                                      });
                                    } catch (e) {
                                      setState(() => screen = "Error");
                                    }
                                    break;
                                  case "C":
                                    screen = "0";
                                    break;
                                  case "⌫":
                                    screen.length > 1
                                        ? screen = screen.substring(
                                            0,
                                            screen.length - 1,
                                          )
                                        : screen = "0";
                                    break;
                                  case "%":
                                    if (isOneCalculationComplete) {
                                      isOneCalculationComplete = false;
                                    }
                                    // Don't let them start with a % or put two in a row
                                    if (screen != "0" &&
                                        !screen.endsWith("%")) {
                                      screen += "%";
                                    }
                                    break;
                                  case ".":
                                    if (isOneCalculationComplete) {
                                      screen = "0.";
                                      isOneCalculationComplete = false;
                                    } else {
                                      // 1. Split the screen by operators to get the "last" number part
                                      // 2. Check if that last part already contains a dot
                                      List<String> parts = screen.split(
                                        RegExp(r'[+\-×÷]'),
                                      );
                                      if (!parts.last.contains('.')) {
                                        screen += ".";
                                      }
                                    }
                                    break;
                                  case "+":
                                  case "-":
                                  case "×":
                                  case "÷":
                                    if (isOneCalculationComplete) {
                                      isOneCalculationComplete =
                                          false; // Reset the flag so we can keep typing
                                    }
                                    screen += textButtons[index];
                                    break;
                                  case "@":
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => DevDesc(),
                                      ),
                                    );

                                  default:
                                    if (screen.length == 20) {
                                      screen = "0";
                                      break;
                                    }
                                    if (screen == "0" ||
                                        isOneCalculationComplete) {
                                      screen = textButtons[index];
                                      isOneCalculationComplete = false;
                                    } else {
                                      screen += textButtons[index];
                                    }
                                    break;
                                }
                              });
                            },
                            child: Center(child: buttons()[index]),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

List<String> textButtons = [
  "C",
  "÷",
  "×",
  "⌫",
  "7",
  "8",
  "9",
  "-",
  "4",
  "5",
  "6",
  "+",
  "1",
  "2",
  "3",
  "@",
  "%",
  "0",
  ".",
  "=",
];

List<Widget> buttons() {
  return textButtons
      .map(
        (x) => Text(
          x,
          style: TextStyle(
            fontSize: 30,
            color: Colors.deepPurple[100],
            fontWeight: FontWeight.bold,
          ),
        ),
      )
      .toList();
}

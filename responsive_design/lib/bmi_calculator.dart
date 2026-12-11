import 'dart:math';
import 'package:flutter/material.dart';

class BmiCalculator {
  final int height;
  final int weight;
  late double bmi;

  BmiCalculator({required this.height, required this.weight}) {
    bmi = weight / pow(height / 100, 2);
  }

  String calculateBMI() {
    return bmi.toStringAsFixed(1); 
  }

  String getResult() {
    if (bmi >= 30) {
      return 'Obese';
    } else if (bmi >= 25) {
      return 'Overweight';
    } else if (bmi >= 18.5) {
      return 'Normal';
    } else {
      return 'Underweight';
    }
  }

  Color getResultColor() {
    if (bmi >= 25) {
      return  Colors.red; 
    } else if (bmi >= 18.5) {
      return  Colors.green; 
    } else {
      return Colors.amber; 
    }
  }

  String getDescription() {
    if (bmi >= 30) {
      return 'You have a much higher than normal body weight. Try to exercise more and follow a healthy diet.';
    } else if (bmi >= 25) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    } else if (bmi >= 18.5) {
      return 'You Have a Normal Body Weight, Good Job.';
    } else {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    }
  }
}
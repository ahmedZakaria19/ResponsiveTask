import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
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
      return 'obese'.tr();
    } else if (bmi >= 25) {
      return 'overweight'.tr();
    } else if (bmi >= 18.5) {
      return 'normal'.tr();
    } else {
      return 'underweight'.tr();
    }
  }

  Color getResultColor() {
    if (bmi >= 25) {
      return Colors.red;
    } else if (bmi >= 18.5) {
      return Colors.green;
    } else {
      return Colors.amber;
    }
  }

  String getDescription() {
    if (bmi >= 30) {
      return 'obese_desc'.tr();
    } else if (bmi >= 25) {
      return 'overweight_desc'.tr();
    } else if (bmi >= 18.5) {
      return 'normal_desc'.tr();
    } else {
      return 'underweight_desc'.tr();
    }
  }
}
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:responsive_design/bmi_calculator.dart';
import 'package:responsive_design/result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double height = 150;
  int weight = 60;
  int age = 26;
  String sex = "Male";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C2135),
      appBar: AppBar(
        title: Text(
          "app_title".tr(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              if (context.locale.languageCode == 'ar') {
                context.setLocale(const Locale('en'));
              } else {
                context.setLocale(const Locale('ar'));
              }
            },
            icon: const Icon(Icons.translate, color: Colors.white),
          ),
        ],
        centerTitle: true,
        backgroundColor: const Color(0xFF24263B),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  SexCard(
                    sex: 'Male',
                    label: 'male'.tr(),
                    isSelected: sex == "Male",
                    onTap: () {
                      setState(() {
                        sex = "Male";
                      });
                    },
                  ),
                  const SizedBox(width: 10),
                  SexCard(
                    sex: 'Female',
                    label: 'female'.tr(),
                    isSelected: sex == "Female",
                    onTap: () {
                      setState(() {
                        sex = "Female";
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "height".tr(),
                      style: const TextStyle(
                        fontSize: 20,
                        color: Color(0xFF8B8C9E),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "${height.toInt()}",
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "cm".tr(),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      min: 100,
                      max: 250,
                      activeColor: const Color(0xFFE83D67),
                      value: height,
                      onChanged: (v) {
                        setState(() {
                          height = v;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  CounterCard(
                    value: weight,
                    lable: 'weight'.tr(),
                    onIncrement: () {
                      setState(() {
                        weight++;
                      });
                    },
                    onDecrement: () {
                      setState(() {
                        if (weight > 1) weight--;
                      });
                    },
                  ),
                  const SizedBox(width: 9),
                  CounterCard(
                    value: age,
                    lable: "age".tr(),
                    onIncrement: () {
                      setState(() {
                        age++;
                      });
                    },
                    onDecrement: () {
                      setState(() {
                        if (age > 1) age--;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 27),
              InkWell(
                onTap: () {
                  BmiCalculator calc = BmiCalculator(
                    height: height.toInt(),
                    weight: weight,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultScreen(
                        bmiResult: calc.calculateBMI(),
                        resultText: calc.getResult(),
                        description: calc.getDescription(),
                        resultColor: calc.getResultColor(),
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE83D67),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "calculate".tr(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class CounterCard extends StatelessWidget {
  const CounterCard({
    super.key,
    required this.value,
    required this.lable,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int value;
  final String lable;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF24263B),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              lable,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w300,
                color: Color(0xFF8B8C9E),
              ),
            ),
            Text(
              "$value",
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B8C9E),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: onDecrement,
                    icon: const Icon(Icons.remove, color: Colors.white, size: 20),
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B8C9E),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: onIncrement,
                    icon: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SexCard extends StatelessWidget {
  const SexCard({
    super.key,
    required this.sex,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String sex;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? const Color(0xFFE83D67) : Colors.transparent,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFF24263B),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                sex == "Male" ? Icons.male : Icons.female,
                color: Colors.white,
                size: 80,
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(fontSize: 20, color: Color(0xFF8B8C9E)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
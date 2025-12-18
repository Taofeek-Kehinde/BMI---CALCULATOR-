
import 'package:flutter/material.dart';

class BMISliderPage extends StatefulWidget {
  const BMISliderPage({super.key});

  @override
  State<BMISliderPage> createState() => _BMISliderPageState();
}

class _BMISliderPageState extends State<BMISliderPage> {
  double height = 170.0;
  double weight = 65.0;
  double? bmiResult;
  String? bmiCategory;
  Color? bmiColor;

  void calculateBMI() {
    double heightM = height / 100;
    double bmi = weight / (heightM * heightM);
    
    setState(() {
      bmiResult = double.parse(bmi.toStringAsFixed(1));
      
      if (bmi < 18.5) {
        bmiCategory = 'Underweight';
        bmiColor = Colors.blue;
      } else if (bmi >= 18.5 && bmi < 25) {
        bmiCategory = 'Normal';
        bmiColor = Colors.green;
      } else if (bmi >= 25 && bmi < 30) {
        bmiCategory = 'Overweight';
        bmiColor = Colors.orange;
      } else {
        bmiCategory = 'Obese';
        bmiColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator (Sliders)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Height Slider
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Height: ${height.toStringAsFixed(0)} cm',
                      style: const TextStyle(fontSize: 20),
                    ),
                    Slider(
                      value: height,
                      min: 100,
                      max: 250,
                      divisions: 150,
                      label: height.toStringAsFixed(0),
                      onChanged: (value) {
                        setState(() {
                          height = value;
                        });
                        calculateBMI();
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Weight Slider
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Weight: ${weight.toStringAsFixed(0)} kg',
                      style: const TextStyle(fontSize: 20),
                    ),
                    Slider(
                      value: weight,
                      min: 30,
                      max: 200,
                      divisions: 170,
                      label: weight.toStringAsFixed(0),
                      onChanged: (value) {
                        setState(() {
                          weight = value;
                        });
                        calculateBMI();
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Display Result
            if (bmiResult != null) ...[
              const SizedBox(height: 20),
              Card(
                color: bmiColor?.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        'BMI: ${bmiResult!.toStringAsFixed(1)}',
                        style: TextStyle(
                          fontSize: 32,
                          color: bmiColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        bmiCategory!,
                        style: TextStyle(
                          fontSize: 24,
                          color: bmiColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
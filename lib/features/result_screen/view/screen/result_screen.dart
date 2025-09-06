import 'package:bmi_calculator1/features/calculate_screen/view/screen/calculate_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.withOpacity(0.1),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                  "Your BMI:",
                  style: TextStyle(fontSize: 16, color:  Color(0xff0a1207),)
              ),
              const SizedBox(height: 5),
              const Text(
                "22.5",
                style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Normal",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 10),

              Container(
                height: 10,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [
                    Colors.blue,
                    Colors.green,
                    Colors.yellow,
                    Colors.red
                  ]),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _resultItem("65 kg", "Weight"),
                  _resultItem("170 cm", "Height"),
                  _resultItem("26 age", "Age"),
                  _resultItem("male", "Gender"),
                ],
              ),
              const SizedBox(height: 15),
              const Text(
                "Healthy weight for the height:",
                style: TextStyle(fontSize: 14, color: Color(0xff0a1207)),
              ),
              const Text(
                "53.5 kg - 72.3 kg",
                style: TextStyle(
                    fontSize: 15,
                    color: Color(0xff519234),
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CalculateScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.only(
                        top: 10, bottom: 15, left: 100, right: 100),
                    backgroundColor: Color(0xff65b741),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "Close",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _resultItem extends StatelessWidget {
  final String value;
  final String label;
  const _resultItem(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Color(0xff519234))),
        Text(label, style: const TextStyle(color: Color(0xffacacac), fontSize: 12))
      ],
    );
  }
}
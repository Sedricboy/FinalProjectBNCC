import 'package:flutter/material.dart';

class AreaScreen extends StatefulWidget {
  const AreaScreen({super.key});

  @override
  State<AreaScreen> createState() => _AreaScreenState();
}

class _AreaScreenState extends State<AreaScreen> {
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();

  String result = "";
  String selectedShape = "Square";

  void calculate() {
    double value1 = double.tryParse(controller1.text) ?? 0;
    double value2 = double.tryParse(controller2.text) ?? 0;

    double area = 0;

    if (selectedShape == "Square") {
      area = value1 * value1;
    } else if (selectedShape == "Triangle") {
      area = 0.5 * value1 * value2;
    } else if (selectedShape == "Circle") {
      area = 3.14 * value1 * value1;
    }

    setState(() {
      result = area.toStringAsFixed(2);
      controller1.clear();
      controller2.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          DropdownButton<String>(
            value: selectedShape,
            isExpanded: true,
            items: const [
              DropdownMenuItem(
                value: "Square",
                child: Text("Square"),
              ),
              DropdownMenuItem(
                value: "Triangle",
                child: Text("Triangle"),
              ),
              DropdownMenuItem(
                value: "Circle",
                child: Text("Circle"),
              ),
            ],
            onChanged: (value) {
              setState(() {
                selectedShape = value!;

                controller1.clear();
                controller2.clear();

                result = "";
              });
            },
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller1,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Input Value 1",
            ),
          ),
          const SizedBox(height: 20),
          if (selectedShape == "Triangle")
            TextField(
              controller: controller2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Input Value 2",
              ),
            ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: calculate,
            child: const Text("Calculate"),
          ),
          const SizedBox(height: 20),
          Text(
            "Result: $result",
            style: const TextStyle(fontSize: 24),
          ),
        ],
      ),
    );
  }
}
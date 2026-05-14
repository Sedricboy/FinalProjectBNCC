import 'package:flutter/material.dart';

class VolumeScreen extends StatefulWidget {
  const VolumeScreen({super.key});

  @override
  State<VolumeScreen> createState() => _VolumeScreenState();
}

class _VolumeScreenState extends State<VolumeScreen> {
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  final controller3 = TextEditingController();

  String result = "";
  String selectedShape = "Block";

  void calculate() {
    double a = double.tryParse(controller1.text) ?? 0;
    double b = double.tryParse(controller2.text) ?? 0;
    double c = double.tryParse(controller3.text) ?? 0;

    double volume = 0;

    if (selectedShape == "Block") {
      volume = a * b * c;
    } else if (selectedShape == "Pyramid") {
      volume = (a * b * c) / 3;
    } else if (selectedShape == "Cylinder") {
      volume = 3.14 * a * a * b;
    }

    setState(() {
      result = volume.toStringAsFixed(2);
      controller1.clear();
      controller2.clear();
      controller3.clear();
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
                value: "Block",
                child: Text("Block"),
              ),
              DropdownMenuItem(
                value: "Pyramid",
                child: Text("Pyramid"),
              ),
              DropdownMenuItem(
                value: "Cylinder",
                child: Text("Cylinder"),
              ),
            ],
           onChanged: (value) {
              setState(() {
              selectedShape = value!;

              controller1.clear();
              controller2.clear();
              controller3.clear();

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
          TextField(
            controller: controller2,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Input Value 2",
            ),
          ),
          const SizedBox(height: 20),
          if (selectedShape != "Cylinder")
            TextField(
              controller: controller3,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Input Value 3",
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
import 'package:flutter/material.dart';

class TemperatureScreen extends StatefulWidget {
  final InputDecoration inputDecoration = InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white, width: 1.0),
      borderRadius: BorderRadius.circular(12),
    ),
    hintText: 'Enter a temperature',
    hintStyle: const TextStyle(color: Colors.white),
  );
  TemperatureScreen({super.key});
  

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  String result = "0";

  Color get textColor => result == "You can only input NUMBER!!!" ? Colors.red : Colors.black ;
  
  void calculate(String input){
    double? degree = double.tryParse(input);
    setState(() {
      if(input.isEmpty){
        result = "0";
      }else if(degree == null){
        result = "You can only input NUMBER!!!";
      }else{
        result = (1.8 * degree + 32).toStringAsFixed(2);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.thermostat_outlined,
              size: 120,
              color: Colors.white,
            ),
            const Center(
              child: Text(
                "Converter",
                style: TextStyle(color: Colors.white, fontSize: 45),
              ),
            ),
            const SizedBox(height: 50),
            const Text("Temperature in Degrees:"),
            const SizedBox(height: 10),
            TextField(
              onChanged: (value) {
                calculate(value);
              },
              decoration: widget.inputDecoration,
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),
            const Text("Temperature in Fahrenheit:"),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child:  Text(result, style: TextStyle(color: textColor)),
            ),
          ],
        ),
      ),
    );
  }
}


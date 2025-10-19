import 'package:flutter/material.dart';

class ColorPicker extends StatefulWidget {
  const ColorPicker({super.key});

  @override
  State<ColorPicker> createState() => _ColorPickerState();
}

class _ColorPickerState extends State<ColorPicker> {

  double _red = 0.0;
  double _green = 0.0;
  double _blue = 0.0;

  void _onRedChange(double value) {
    setState(() {
      _red = value;
    });
  }

  void _onGreenChange(double value) {
    setState(() {
      _green = value;
    });
  }

  void _onBlueChange(double value) {
    setState(() {
      _blue = value;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [

          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(

              color: Color.fromRGBO(
                _red.toInt(),
                _green.toInt(),
                _blue.toInt(),
                1.0,
              ),

            ),
          ),
          const SizedBox(height: 32),


          Row(
            children: [
              const Text("Red: "),
              Text(
                _red.toInt().toString(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Slider(
            value: _red,
            min: 0,
            max: 255,
            onChanged: _onRedChange,
            activeColor: Colors.brown,
          ),


          Row(
            children: [
              const Text("Green: "),
              Text(
                _green.toInt().toString(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Slider(
            value: _green,
            min: 0,
            max: 255,
            onChanged: _onGreenChange,
            activeColor: Colors.brown,
          ),


          Row(
            children: [
              const Text("Blue: "),
              Text(
                _blue.toInt().toString(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Slider(
            value: _blue,
            min: 0,
            max: 255,
            onChanged: _onBlueChange,
            activeColor: Colors.brown,
          ),
        ],
      ),
    );
  }
}
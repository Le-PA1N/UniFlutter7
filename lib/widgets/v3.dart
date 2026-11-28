import 'package:flutter/material.dart';


class V3 extends StatefulWidget{
  const V3({super.key});

  @override
  State<V3> createState() => _V3State();
}

class _V3State extends State<V3>{

  double _red = 0.0;
  double _green = 0.0;
  double _blue = 0.0;

  _onRedChange(double val){
    setState(() {
      _red = val;
    });
  }
  _onGreenChange(double val){
    setState(() {
      _green = val;
    });
  }
  _onBlueChange(double val){
    setState(() {
      _blue = val;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 250,
                  width: 250,
                  decoration: BoxDecoration(
                    color: Color.from(alpha: 1, red: _red / 255, green: _green / 255, blue: _blue / 255),
                  ),
                )
              ],
            ),
            Text("Red: ${_red.toStringAsFixed(2)}"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Slider(
                  value: _red, min: 0, max: 255,
                  onChanged: _onRedChange,
                )
              ],
            ),
            Text("Green: ${_green.toStringAsFixed(2)}"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Slider(
                  value: _green, min: 0, max: 255,
                  onChanged: _onGreenChange,
                )
              ],
            ),
            Text("Blue: ${_blue.toStringAsFixed(2)}"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Slider(
                  value: _blue, min: 0, max: 255,
                  onChanged: _onBlueChange,
                )
              ],
            ),
          ],
        ),
      )
    );
  }
}
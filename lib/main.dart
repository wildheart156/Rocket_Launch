import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;

  Color _getColor() {
    if (_counter == 0) return Colors.red;
    if (_counter <= 50) return Colors.orange;
    return Colors.green;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rocket Launch Controller')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: _getColor(),
              child: Text(
                _counter == 100 ? "LIFTOFF!" : "$_counter", 
                style: const TextStyle(fontSize: 50.0)),
            ),
          ),

          //Slider -----
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          const SizedBox(height: 20),


          //Buttons Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

          //Increment +1 button
          ElevatedButton(
            onPressed: (){
              setState(() {
                if (_counter < 100) _counter++;
              });
            },
            child: const Text("Ignite"),
          ),

          //Decrement -1 button
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (_counter > 0) _counter--;
              });
            },
            child: const Text("Decrement"),
          ),


          //Reset button
          ElevatedButton(
            onPressed: () {
              setState(() {
                _counter = 0;
              });
            },
            child: const Text("Reset"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

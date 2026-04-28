import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StopWatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  int mill = 0;
  bool isRunning = false;
  Timer? timer;

  void startTimer(){
    if(isRunning) return;

    isRunning = true;

    timer = Timer.periodic(Duration(milliseconds: 10),(timer){
      setState(() {
        mill += 10;
      });
    });
  }
  void pauseTimer(){
    if(!isRunning) return;

    timer?.cancel();
    isRunning = false;

  }
  void resetTimer(){
    timer?.cancel();
    setState(() {
      mill = 0;
      isRunning = false;
    });
  }
  String formatTime(int ms){
    int seconds = (ms ~/ 1000) % 60;
    int minutess = (ms ~/ 60000);
    int millisec = (ms % 1000) ~/10;

    return "${minutess.toString().padLeft(2, '0')}:"
        "${seconds.toString().padLeft(2, '0')}:"
        "${millisec.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('StopWatch'),
      ),
      body: Center(),
    );
  }
}

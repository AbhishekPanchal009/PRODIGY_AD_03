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
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('StopWatch',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.orange,
      ),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(formatTime(mill),
              style: TextStyle(
                color: Colors.orangeAccent,
                  fontSize: 70,
                fontWeight: FontWeight.w600,
                letterSpacing: 2
              ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: (){pauseTimer();},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)
                      )
                    ),
                    child: Text('Pause')
                ),
                ElevatedButton(onPressed: (){startTimer();},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)
                      )
                    ),
                    child: Text('Start')
                ),
                ElevatedButton(onPressed: (){resetTimer();},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)
                      )
                    ),
                    child: Text('Reset'))
              ],
            )
          ],
        ),
      ),
    );
  }
}

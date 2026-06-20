import 'package:flutter/material.dart';
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // Variables de lógica para el botón
  Random random = Random();
  int i = 0;
  int get j => i + 1;
  int lap = 1 ;

  int get divisor {
    if (lap < 7) {
      return lap;
    } else {
      return 7;
    }
  }

  String formatMinutes(int minutes) {
    int hours = minutes ~/ 60;
    int mins = minutes % 60;

    return '$hours h $mins m';
}

  // Dias de la semana y sus tiempos 📅
  List<int> dailyTime = [0,0,0,0,0,0,0];
  List<String> weekDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

  String get day => weekDays[i];

  int get monday => dailyTime[0];
  int get tuesday => dailyTime[1];
  int get wednesday => dailyTime[2];
  int get thursday => dailyTime[3];
  int get friday => dailyTime[4];
  int get saturday => dailyTime[5];
  int get sunday => dailyTime[6];


  int get maxScreenTime {
    int max = dailyTime[0];

    for (int day in dailyTime) {
      if (day > max) {
        max = day;
      }
    }

    return max;
  }

  int get maxScreenTimeDay {
  for (int i = 0; i < dailyTime.length; i++) {
    if (dailyTime[i] == maxScreenTime) {
      return i;
    }
  }

  return 0;
}


  // Variables de control de minutos
  int screenMinutes = 0;
  int weeklyTotal = 0;

  // Variables de separación horas - minutos
  int get dailyHours => screenMinutes ~/ 60;
  int get dailyMinutes => screenMinutes % 60;

  int get weeklyAverageMin => weeklyTotal ~/ divisor;
  int get weeklyHours => weeklyAverageMin ~/ 60;
  int get weeklyMinutes => weeklyAverageMin % 60;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('$day'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 25),
        child:Column(
          children:[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text('Screen Time:', style: TextStyle(fontSize: 15),), 
                    Text('$dailyHours h $dailyMinutes min', style: TextStyle(fontSize: 35),),
                  ]
                ), 
                Column (
                  children: [
                    Text('Weekly Average:', style: TextStyle(fontSize: 15),), 
                    Text('$weeklyHours h $weeklyMinutes m', style: TextStyle(fontSize: 35),),
                  ]
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(""),
                    Text("Most used day: ${weekDays[maxScreenTimeDay]}: ${formatMinutes(maxScreenTime)}"),
                    Text(""),
                    Text("Monday: ${formatMinutes(monday)}"),
                    Text("Tuesday: ${formatMinutes(tuesday)}"),
                    Text("Wednesday: ${formatMinutes(wednesday)}"),
                    Text("Thursday: ${formatMinutes(thursday)}"),
                    Text("Friday: ${formatMinutes(friday)}"),
                    Text("Saturday: ${formatMinutes(saturday)}"),
                    Text("Sunday: ${formatMinutes(sunday)}")
                  ],
                )
              ],
            )
          ] 
        )
      ), 
     floatingActionButton: FloatingActionButton(onPressed: () {
        setState(() {
          screenMinutes = random.nextInt(500) + 61;
          weeklyTotal = 0;

          if (i < 6) {
            dailyTime[i] = screenMinutes;
            i++;
          }
          else if (i == 6) {
            dailyTime[i] = screenMinutes;
            i = 0;
          }
          for (int i = 0; i < 7; i++) {
            weeklyTotal += dailyTime[i];
          }

          lap++;
        });
      },

      child: const Icon(Icons.update),
      ),
      
    );
  } 
}

// DEBUGGEAR LOGICA DEL PROMEDIO 🚩🚩🚩
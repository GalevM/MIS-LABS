import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mis_labs/models/exam.dart';

class DetailsPage extends StatelessWidget {
  final Exam exam;

  const DetailsPage({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final currentTime = DateTime.now();
    String examRemainingTime;

    if (exam.dateTime.isBefore(currentTime)) {
      examRemainingTime = "Already finished";
    } else {
      final remainingTime = exam.dateTime.difference(currentTime);
      final remainingDays = remainingTime.inDays;
      final remainingHours = remainingTime.inHours % 24;

      examRemainingTime =
          "Remaining time: $remainingDays days, $remainingHours hours";
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.name),
        backgroundColor: Color.fromRGBO(209, 168, 155, 1.0),
      ),
      backgroundColor: Color.fromRGBO(227, 222, 222, 1.0),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "This exam is taking place on: ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Text(
              "Location:  ${exam.rooms.join(', ')}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            Text(
              examRemainingTime,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: exam.dateTime.isBefore(currentTime)
                    ? Colors.red
                    : Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mis_labs/widgets/exams_grid.dart';

import '../models/exam.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Exam> exams = [
    Exam(
      name: "Exam1",
      dateTime: DateTime(2025, 10, 10, 9, 0),
      rooms: ["Room 1"],
    ),
    Exam(
      name: "Exam2",
      dateTime: DateTime(2025, 10, 10, 11, 30),
      rooms: ["Room 2.1", "Room 2.2"],
    ),
    Exam(
      name: "Exam3",
      dateTime: DateTime(2025, 11, 11, 14, 0),
      rooms: ["Room 3.1", "Room 3.2"],
    ),
    Exam(
      name: "Exam4",
      dateTime: DateTime(2025, 10, 11, 16, 15),
      rooms: ["Room 4.1", "Room 4.2"],
    ),
    Exam(
      name: "Exam5",
      dateTime: DateTime(2025, 11, 12, 10, 0),
      rooms: ["Room 5.1", "Room 5.2"],
    ),
    Exam(
      name: "Exam6",
      dateTime: DateTime(2025, 10, 12, 13, 30),
      rooms: ["Room 6.1", "Room 6.2", "Room 6.3"],
    ),
    Exam(
      name: "Exam7",
      dateTime: DateTime(2025, 11, 13, 9, 30),
      rooms: ["Room 7.1", "Room 7.2"],
    ),
    Exam(
      name: "Exam8",
      dateTime: DateTime(2025, 10, 13, 15, 0),
      rooms: ["Room 8.1", "Room 8.2"],
    ),
    Exam(
      name: "Exam9",
      dateTime: DateTime(2025, 10, 14, 11, 0),
      rooms: ["Room 9.1", "Room 9.2"],
    ),
    Exam(
      name: "Exam10",
      dateTime: DateTime(2025, 11, 14, 14, 45),
      rooms: ["Room 10.1", "Room 10.2"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    exams.sort((ex1, ex2) => Comparable.compare(ex1.dateTime, ex2.dateTime));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(child: ExamsGrid(exams: exams)),
            SizedBox(height: 15),
            Chip(
              label: Text(
                "Total exams: ${exams.length}",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

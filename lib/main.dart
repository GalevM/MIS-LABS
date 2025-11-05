import 'package:flutter/material.dart';
import 'package:mis_labs/screens/details.dart';
import 'package:mis_labs/screens/home.dart';

import 'models/exam.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromRGBO(209, 168, 155, 1.0),
        ),
      ),
      initialRoute: "/",
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          return MaterialPageRoute(
            builder: (_) => const MyHomePage(title: 'Exams schedule - 221224'),
          );
        }

        if (settings.name == "/details") {
          final exam = settings.arguments as Exam?;
          if (exam == null) {
            return MaterialPageRoute(
              builder: (_) =>
                  Scaffold(body: Center(child: Text("No exam found!"))),
            );
          }
          return MaterialPageRoute(builder: (_) => DetailsPage(exam: exam));
        }

        return null;
      },
    );
  }
}

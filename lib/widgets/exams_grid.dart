import 'package:flutter/cupertino.dart';
import 'package:mis_labs/models/exam.dart';
import 'package:mis_labs/widgets/exam_card.dart';

class ExamsGrid extends StatefulWidget {
  final List<Exam> exams;

  const ExamsGrid({super.key, required this.exams});

  @override
  State<StatefulWidget> createState() => _ExamsGridState();
}

class _ExamsGridState extends State<ExamsGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
      ),
      itemCount: widget.exams.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return ExamCard(exam: widget.exams[index]);
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mis_labs/models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  String _formatTime(DateTime dt) {
    final hour = dt.hour;
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _formatDate(DateTime dt) {
    return '${dt.day}.${dt.month}.${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());
    final Color cardColor = isPast
        ? const Color.fromRGBO(236, 122, 122, 1.0)
        : const Color.fromRGBO(199, 225, 199, 1.0);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: cardColor,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 18, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_month, size: 19, color: Colors.black54),
                  SizedBox(width: 7),
                  Text(
                    '${_formatDate(exam.dateTime)}  ${_formatTime(exam.dateTime)}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Icon(
                    Icons.meeting_room_sharp,
                    size: 19,
                    color: Colors.black54,
                  ),
                  SizedBox(width: 7),
                  Text(
                    'Rooms:',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 6),
              ...exam.rooms.map((room) {
                return Padding(
                  padding: EdgeInsets.only(left: 12, bottom: 3),
                  child: Text(
                    '• $room',
                    style: TextStyle(fontSize: 15, height: 1.5),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

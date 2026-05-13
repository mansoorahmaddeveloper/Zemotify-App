import 'package:flutter/material.dart';
Widget tableCell(String text, double width) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 8),
    child: Text(text, style: TextStyle(fontSize: 12)),
  );
}
Widget tablePriority(String text, double width) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 8),
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(text,
          style: TextStyle(color: Colors.red, fontSize: 10)),
    ),
  );
}
Widget tableStatus(String status,double width ) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 8),
    child: Container(
      height: 25,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Text(status,textAlign: TextAlign.center,
        style: TextStyle(
        fontSize: 12,
      ),),
    ),
  );
}
Widget tableDate(String date, double width) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 8),
    child: Row(
      children: [
        Icon(Icons.calendar_today, size: 12, color: Colors.grey),
        SizedBox(width: 4),
        Text(date, style: TextStyle(fontSize: 10)),
      ],
    ),
  );
}

Widget tableTime(String time, double width) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 8),
    child: Row(
      children: [
        Icon(Icons.access_time, size: 12, color: Colors.grey),
        SizedBox(width: 4),
        Text(time, style: TextStyle(fontSize: 10)),
      ],
    ),
  );
}
Widget tableCellBox(String text, double width) {
  return Container(
    width: width,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: Colors.blue,
        ),
      ),
    ),
  );
}
Widget tableUser(String user, String name, double width) {
  return Container(
    width: width,
    padding: EdgeInsets.symmetric(horizontal: 8),
    child: Row(
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: Color(0xFFE0E7FF),
          child:
          Text(user,
            style:
            TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color:Color.fromRGBO(79, 57, 246, 1),
            ),
          ),

        ),
        SizedBox(width: 6),
        Text(name, style: TextStyle(fontSize: 12)),
      ],
    ),
  );
}
Widget taskRow({
  required String title,
  required String task_project,
  required String team,
  required String priority,
  required String status,
  required String start_date,
  required String due_date,
  required String hours_spent,
  required String user,
  required String userName,
}) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 14),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Color(0XFFE5E7EB)),right:BorderSide(color: Color(0XFFE5E7EB)),left: BorderSide(color: Color(0XFFE5E7EB)) ),
    ),
    child: Row(
      children: [
        tableCell(title, 150),

        tableCellBox(task_project, 120),

        tableCell(team, 180),

        tablePriority(priority, 100),

        tableStatus(status,120),

        tableDate(start_date, 120),

        tableDate(due_date, 120),

        tableTime(hours_spent, 80),

        tableUser(user, userName, 220),
      ],
    ),
  );
}
Widget headerRow() {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: Color(0XFFF9FAFB),
    border: Border.all(color: Color(0XFFE5E7EB))
    ),
    child: Row(
      children: [
        tableCell("TASK", 150),
        tableCell("PROJECT", 120),
        tableCell("TEAM", 180),
        tableCell("PRIORITY", 100),
        tableCell("STATUS", 120),
        tableCell("START DATE", 120),
        tableCell("DUE DATE", 120),
        tableCell("TIME", 80),
        tableCell("ASSIGNEE", 140),
      ],
    ),
  );
}
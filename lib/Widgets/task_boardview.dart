import 'package:flutter/material.dart';
Widget taskCard({
  required String title,
  required String project,
  required String team,
  required String priority,
  required String startDate,
  required String endDate,
  required String time,
  required String user,
}) {
  return Container(
    width: 320,
    margin: EdgeInsets.only(bottom: 15),
    padding: EdgeInsets.all(12),

    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Project + Priority
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                project,
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromRGBO(79, 57, 246, 1),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                priority,
                style: TextStyle(
                  fontSize: 12,
                  color: Color.fromRGBO(231, 0, 11, 1),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 12),

        // Title
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        SizedBox(height: 6),

        // Team
        Text(team, style: TextStyle(fontSize: 12, color: Colors.grey)),

        SizedBox(height: 12),

        //  Dates
        Row(
          children: [
            Icon(Icons.calendar_today, size: 12, color: Colors.grey),
            SizedBox(width: 4),
            Text(startDate, style: TextStyle(fontSize: 10)),
            SizedBox(width: 10),
            Icon(Icons.calendar_today, size: 12, color: Colors.grey),
            SizedBox(width: 4),
            Text(endDate, style: TextStyle(fontSize: 10)),
          ],
        ),

        SizedBox(height: 10),

        //  Time + User
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.access_time, size: 12, color: Colors.grey),
                SizedBox(width: 4),
                Text(time, style: TextStyle(fontSize: 10)),
              ],
            ),
            CircleAvatar(
              radius: 10,
              child: Text(user, style: TextStyle(fontSize: 10)),
            ),
          ],
        ),

        SizedBox(height: 10),

        Container(
          height: 35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
        ),
      ],
    ),
  );
}

Widget statusColumn({
  required String title,
  required int count,
  required List<Widget> tasks,
}) {
  return Container(
    width: 320, // ✅ FIXED WIDTH (IMPORTANT)
    margin: EdgeInsets.all(10),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              CircleAvatar(
                radius: 10,
                child: Text('$count', style: TextStyle(fontSize: 10)),
              ),
            ],
          ),
      
          SizedBox(height: 10),
      

          Expanded(
            child: SingleChildScrollView(
              child: Column(children: tasks),
            ),
          ),
        ],
      ),

  );
}
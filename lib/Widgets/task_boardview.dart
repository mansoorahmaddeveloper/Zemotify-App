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
  required String status,
  required Function(String) onStatusChange,
}) {
  return Container(
    width: 320,
    margin: EdgeInsets.only(bottom: 15),
    padding: EdgeInsets.all(12),

    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Color.fromRGBO(229, 231, 235, 1),),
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
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                project,
                style: TextStyle(
                  fontSize: 15,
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

        SizedBox(height: 8),
        // Title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        // SizedBox(height: 6),
        // Team
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(team, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ),

        SizedBox(height: 12),

        //  Dates
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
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
        ),

        SizedBox(height: 10),

        //  Time + User
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.access_time, size: 12, color: Colors.grey),
                  SizedBox(width: 4),
                  Text(time, style: TextStyle(fontSize: 10)),
                ],
              ),
              Container(
                padding: EdgeInsets.all(2), // border thickness
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white, // border color
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2), // shadow color
                      spreadRadius: 0, // how much it spreads
                      blurRadius: 4,   // softness of shadow
                      offset: Offset(0, 6),
                    ),
                  ]
                ),

                child: CircleAvatar(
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
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        Divider(color: Color.fromRGBO(229, 231, 235, 1),),
        SizedBox(height: 10),
        // Container(
        //   height: 35,
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(8),
        //     border: Border.all(color: Colors.grey.shade300),
        //   ),
        // ),
        // Container(
        //   height: 40,
        //   padding: EdgeInsets.symmetric(horizontal: 10),
        //   decoration: BoxDecoration(
        //     borderRadius: BorderRadius.circular(8),
        //     border: Border.all(color: Colors.grey.shade300),
        //   ),
        //   child: DropdownButtonHideUnderline(
        //     child: DropdownButton<String>(
        //       isExpanded: true,
        //       items: [
        //         "PENDING",
        //         "IN PROGRESS",
        //         "HOLD",
        //         "READY FOR QA",
        //         "QA",
        //         "CLIENT REVIEW",
        //         "DONE",
        //       ].map((value) {
        //         return DropdownMenuItem(
        //           value: value,
        //           child: Text(
        //             value,
        //             style: TextStyle(
        //               color: value == status
        //                   ? Color.fromRGBO(79, 57, 246, 1) // ✅ highlight selected
        //                   : Colors.black,
        //               fontWeight:
        //               value == status ? FontWeight.bold : FontWeight.normal,
        //             ),
        //           ),
        //         );
        //       }).toList(),
        //
        //       onChanged: (newValue) {
        //         if (newValue != null) {
        //           onStatusChange(newValue); // 🔥 MOVE TASK
        //         }
        //       },
        //     ),
        //   ),
        // ),
        Container(
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [

              // 🔥 LEFT ICON (MANUAL)
              Icon(Icons.keyboard_arrow_down_sharp, color: Colors.black54),
              SizedBox(width: 5),
              // 🔥 DROPDOWN
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    // value: status,
                    isExpanded: true,
                    // ❌ REMOVE DEFAULT ICON
                    icon: SizedBox(),

                    items: [
                      "PENDING",
                      "IN PROGRESS",
                      "HOLD",
                      "READY FOR QA",
                      "QA",
                      "CLIENT REVIEW",
                      "DONE",
                    ].map((value) {
                      return DropdownMenuItem(
                        value: value,
                        child: Text(
                          value,
                          style: TextStyle(
                            color: value == status
                                ? Color.fromRGBO(79, 57, 246, 1)
                                : Colors.black,
                            fontWeight: value == status
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      );
                    }).toList(),

                    onChanged: (newValue) {
                      if (newValue != null) {
                        onStatusChange(newValue);
                      }
                    },
                  ),
                ),
              ),
            ],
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
    width: 320,
    margin: EdgeInsets.all(10),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Color.fromRGBO(229, 231, 235, 1), )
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
                backgroundColor: Color(0XFFF3F4F6),
                child: Text('$count', style: TextStyle(fontSize: 10, color: Color(0XFF6A7282))),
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
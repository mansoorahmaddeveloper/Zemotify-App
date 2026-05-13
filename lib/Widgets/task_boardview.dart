import 'package:flutter/material.dart';
import 'package:practice_app/tasks.dart';
import 'package:practice_app/services/task_service.dart';
import 'package:practice_app/services/task_permissions.dart';

Widget taskCard({
  required String title,
  required String task_project,
  required String team,
  required String priority,
  required String start_date,
  required String due_date,
  required String? hours_spent,
  required String user,
  required String status,
  required Function(String) onStatusChange,
}) {
  return Container(
    width: 320,
    margin: EdgeInsets.only(bottom: 11,right: 11,left: 11),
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
                task_project,
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromRGBO(79, 57, 246, 1),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                border: Border.all(color: Color(0XFFFFE2E2)),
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

        SizedBox(height: 10),
        // Title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(
            title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        // SizedBox(height: 6),
        // Team
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Text(team, style: TextStyle(fontSize: 12, color: Color(0XFF4A5565))),
        ),

        SizedBox(height: 12),

        //  Dates
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              // 🔹 START DATE
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Color(0XFF99A1AF),
                    ),
                    const SizedBox(width: 6),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Start",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0XFF6A7282),
                          ),
                        ),
                        Text(
                            start_date,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 20),

              // 🔹 DUE DATE
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Color(0XFF99A1AF),
                    ),
                    const SizedBox(width: 6),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Due",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0XFF6A7282),
                          ),
                        ),

                        Text(
                          due_date,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
                  Icon(Icons.access_time, size: 12, color: Color(0XFF4A5565)),
                  SizedBox(width: 4),
                  Text(hours_spent?.toString() ?? "0:00", style: TextStyle(fontSize: 10,color: Color(0XFF4A5565))),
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
    // padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Color.fromRGBO(229, 231, 235, 1),)
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔹 Header
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              CircleAvatar(
                radius: 10,
                backgroundColor: Color(0XFFF3F4F6),
                child: Text('$count',
                    style: TextStyle(fontSize: 10, color: Color(0XFF6A7282))),
              ),
            ],
          ),
        ),
        Divider(color: Color(0XFFF3F4F6),),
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

// Widget statusColumn({
//   required String title,
//   required int count,
//   required List<Widget> tasks,
// }) {
//   Color getStatusColor(String title) {
//     switch (title.toLowerCase()) {
//       case "pending":
//         return Color(0xFFD1D5DC);
//       case "in progress":
//         return Color(0xFF8EC5FF);
//       case "hold":
//         return Color(0xFFFFDF20);
//       case "ready for qa":
//         return Color(0xFFDAB2FF);
//       case "qa":
//         return Color(0xFFFFB86A);
//       case "client review":
//         return Color(0xFFFDA5D5);
//       case "done":
//         return Color(0xFF7BF1A8);
//       default:
//         return Color(0xFFE5E7EB);
//     }
//   }
//   final Color statusColor = getStatusColor(title);
//
//   return Container(
//     width: 320,
//     margin: const EdgeInsets.all(10),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(15),
//       border: Border.all(
//         color: const Color.fromRGBO(229, 231, 235, 1),
//       ),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         /// 🔥 TOP STATUS BAR
//         Container(
//           height: 5,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             color: statusColor,
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(15),
//               topRight: Radius.circular(15),
//             ),
//           ),
//         ),
//
//         Padding(
//           padding: const EdgeInsets.all(10),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               /// 🔹 Header
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   CircleAvatar(
//                     radius: 10,
//                     backgroundColor: const Color(0XFFF3F4F6),
//                     child: Text(
//                       '$count',
//                       style: const TextStyle(
//                         fontSize: 10,
//                         color: Color(0XFF6A7282),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 5),
//
//               /// 🔥 FULL WIDTH DIVIDER
//               Container(
//                 height: 2,
//                 width: double.infinity,
//                 color: statusColor.withOpacity(0.4),
//               ),
//
//               const SizedBox(height: 10),
//
//               /// 🔹 TASK LIST
//               SizedBox(height: 10),
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Column(children: tasks),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     ),
//   );
// }
Widget _dateItem(String title, DateTime date) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      const Icon(
        Icons.calendar_today,
        size: 12,
        color: Color(0XFF4A5565),
      ),
      const SizedBox(width: 4),

      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title:",
            style: const TextStyle(
              fontSize: 10,
              color: Color(0XFF4A5565),
            ),
          ),
          const SizedBox(height: 2),

          SizedBox(
            width: 55, // keep consistent like your UI
            child: Text(
              "${date.month}/${date.day}/${date.year}",
              style: const TextStyle(fontSize: 10),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ],
  );
}
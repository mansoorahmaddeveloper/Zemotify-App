// import 'package:flutter/material.dart';
// import 'package:practice_app/Models/workspace_model.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:practice_app/Widgets/CustomTextField.dart';
// import 'package:practice_app/data/task_data.dart';
// import 'package:practice_app/tasks.dart';
//
// class CreateTask extends StatefulWidget {
//   final Workspace workspace;
//   const CreateTask({super.key,required this.workspace});
//   @override
//   State<CreateTask> createState() => _CreateTaskState();
// }
//
// class _CreateTaskState extends State<CreateTask> {
//   final TextEditingController titleController = TextEditingController();
//   final TextEditingController descController = TextEditingController();
//   final TextEditingController startdateController = TextEditingController();
//   final TextEditingController enddateController = TextEditingController();
//   final TextEditingController projectController = TextEditingController();
//   final TextEditingController teamController = TextEditingController();
//   String? selectedPriority;
//   final TextEditingController assignController = TextEditingController();
//   final TextEditingController statusController = TextEditingController();
//   final TextEditingController hoursController = TextEditingController();
//
//   DateTime? selectedDate;
//   final List<String> statuses = [
//     "PENDING",
//     "IN PROGRESS",
//     "HOLD",
//     "READY FOR QA",
//     "QA",
//     "CLIENT REVIEW",
//     "DONE",
//   ];
//   Widget priorityOption(String title) {
//     final isSelected = selectedPriority == title;
//
//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             selectedPriority = title;
//           });
//         },
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 5),
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: isSelected
//                   ? Color.fromRGBO(202, 53, 0, 1)
//                   : const Color.fromRGBO(209, 213, 220, 1),
//               width: 1.2,
//             ),
//           ),
//           child: Center(
//             child: Text(
//               title,
//               style: TextStyle(
//                 color: isSelected ? Color.fromRGBO(202, 53, 0, 1) : Colors.black87,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//   final Map<String, bool> requiredErrors = {};
//   bool validateRequired(String key, String value) {
//     final isEmpty = value.trim().isEmpty;
//
//     setState(() {
//       requiredErrors[key] = isEmpty;
//     });
//
//     return !isEmpty;
//   }
//   String selectedStatus = "PENDING"; // default
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         automaticallyImplyLeading: false,
//         title: ListTile(
//           title: Text(
//             'Create New Task',
//             style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
//           ),
//           subtitle: Text(
//             'Add a new task to your workflow',
//             style: TextStyle(color: Color.fromRGBO(74, 85, 101, 1)),
//           ),
//           trailing: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             icon: Padding(
//               padding: const EdgeInsets.only(left: 50),
//               child: Image.asset(
//                 'assets/images/cross.png',
//                 width: 20,
//                 height: 20,
//               ),
//             ),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             //  SCROLLABLE CONTENT
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CustomTextField(
//                       controller: titleController,
//                       label: "Task Title",
//                       required: true,
//                       isError: requiredErrors["title"] == true,
//                     ),
//                     CustomTextField(
//                       controller: projectController,
//                       // icon: Icons.folder_copy_outlined,
//                       leading: SvgPicture.asset('assets/svg/projects.svg', width: 22, height: 22, colorFilter: ColorFilter.mode(Color.fromRGBO(74, 85, 101, 1), BlendMode.srcIn,),),
//                       label: "Project",
//                       required: true,
//                       isError: requiredErrors["title"] == true,
//                     ),
//                     CustomTextField(
//                       controller: teamController,
//                       leading: SvgPicture.asset('assets/svg/members.svg', width: 22, height: 22, colorFilter: ColorFilter.mode(Color.fromRGBO(74, 85, 101, 1), BlendMode.srcIn,),),
//                       label: "Teams",
//                       required: true,
//                     ),
//                     CustomTextField(
//                       controller: assignController,
//                       label: "Assign To",
//                       leading: SvgPicture.asset('assets/svg/assignedtome.svg', width: 22, height: 22, colorFilter: ColorFilter.mode(Color.fromRGBO(74, 85, 101, 1), BlendMode.srcIn,),),
//                       required: true,
//                     ),
//
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             SvgPicture.asset(
//                               'assets/svg/priority.svg',
//                               width: 22,
//                               height: 22,
//                               colorFilter: const ColorFilter.mode(
//                                 Color.fromRGBO(74, 85, 101, 1),
//                                 BlendMode.srcIn,
//                               ),
//                             ),
//
//                             const SizedBox(width: 8),
//
//                             const Text(
//                               "Priority",
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//
//                             const SizedBox(width: 2),
//
//                             const Text(
//                               "*",
//                               style: TextStyle(
//                                 color: Colors.red,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 8),
//
//                         Row(
//                           children: [
//                             priorityOption("HIGH"),
//                             priorityOption("MEDIUM"),
//                             priorityOption("LOW"),
//                           ],
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 7,),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(left: 8),
//                           child: const Text(
//                             "Initial Status",
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black87,
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(height: 8),
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 12),
//                           decoration: BoxDecoration(
//                             border: Border.all(color: Colors.grey.shade300),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: DropdownButton<String>(
//                             value: selectedStatus,
//                             isExpanded: true,
//                             underline: const SizedBox(),
//                             items: statuses.map((status) {
//                               return DropdownMenuItem(
//                                 value: status,
//                                 child: Text(status),
//                               );
//                             }).toList(),
//                             onChanged: (value) {
//                               setState(() {
//                                 selectedStatus = value!;
//                               });
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 5,),
//                     CustomTextField(
//                       controller: startdateController,
//                       label: "Start Date",
//                       leading: Icon(Icons.calendar_today_outlined),
//                       onTap: () async {
//                         final picked = await showDatePicker(
//                           context: context,
//                           initialDate: DateTime.now(),
//                           firstDate: DateTime(2005),
//                           lastDate: DateTime(2100),
//                         );
//                         if (picked != null) {
//                           setState(() {
//                             selectedDate = picked;
//                             startdateController.text =
//                                 "${picked.day}/${picked.month}/${picked.year}";
//                           });
//                         }
//                       },
//                     ),
//                     CustomTextField(
//                       controller: enddateController,
//                       label: "Due Date",
//                       leading: Icon(Icons.calendar_today_outlined),
//                       onTap: () async {
//                         final picked = await showDatePicker(
//                           context: context,
//                           initialDate: DateTime.now(),
//                           firstDate: DateTime(2005),
//                           lastDate: DateTime(2100),
//                         );
//                         if (picked != null) {
//                           setState(() {
//                             selectedDate = picked;
//                             enddateController.text =
//                                 "${picked.day}/${picked.month}/${picked.year}";
//                           });
//                         }
//                       },
//                       required: true,
//                     ),
//                     CustomTextField(
//                       controller: hoursController,
//                       label: "Estimated Hours",
//                       leading: Icon(Icons.access_time),
//                     ),
//
//                     const SizedBox(height: 10),
//                     CustomTextField(
//                       controller: descController,
//                       label: "Description",
//                       maxLines: 4,
//                       leading: Icon(Icons.description_outlined),
//                       hintText: 'Enter the Task in Detail...',
//                     ),
//                     CustomTextField(
//                       controller: descController,
//                       label: "Internal Note",
//                       maxLines: 3,
//                       leading: Icon(Icons.description_outlined),
//                       hintText: 'Add private notes (visible to team only)...',
//                     ),
//                     const SizedBox(height: 10),
//                     Container(
//                       padding: EdgeInsets.all(13),
//                       // color: Color.fromRGBO(190, 219, 255, 0.3),
//                       decoration: BoxDecoration(
//                         color: Color.fromRGBO(190, 219, 255, 0.3),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Row(
//                         children: [
//                           Text('Note: ',
//                               style: TextStyle(
//                                 color:Color.fromRGBO(25, 60, 184, 1),
//                                 fontWeight: FontWeight.w600,
//                               )
//                           ),
//                           Text.rich(
//                             TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: "Field are marked with ",
//                                   style: TextStyle(
//                                     color:Color.fromRGBO(25, 60, 184, 1),
//                                   )
//                                 ),
//                                 TextSpan(
//                                     text: "*",
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w600,
//                                       color: Colors.red,
//                                     )
//                                 ),
//                                 TextSpan(
//                                   text:" are required",
//                                     style: TextStyle(
//                                       color:Color.fromRGBO(25, 60, 184, 1),
//                                     )
//                                 ),
//                               ]
//                             )
//                           ),
//                         ],
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             ),
//
//             // 🔽 BUTTONS (FIXED POSITION)
//             Column(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   margin: EdgeInsets.only(top: 10, bottom: 10),
//                   child: SizedBox(
//                     height: 50,
//                     width: double.infinity,
//                     child: ElevatedButton(
//
//                       onPressed: () {
//                         final isValid =
//                         validateRequired("title", titleController.text) &
//                         validateRequired("project", projectController.text) &
//                         validateRequired("team", teamController.text) &
//                         validateRequired("assign", assignController.text) &
//                         validateRequired("due", enddateController.text) &
//                         (selectedPriority != null);
//
//                         if (selectedPriority == null) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text("Select priority")),
//                           );
//                           return;
//                         }
//
//                         if (!isValid) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text("Please fill all required fields")),
//                           );
//                           return;
//                         }
//
//                         final newTask = {
//                           "title": titleController.text,
//                           "project": projectController.text,
//                           "team": teamController.text,
//                           "assign": assignController.text,
//                           "priority": selectedPriority,
//                           "status": selectedStatus,
//                           "startDate": startdateController.text,
//                           "endDate": enddateController.text,
//                           "description": descController.text,
//                           "workspaceId": widget.workspace.id,
//                           "user": "A",
//                           "time": "0:00",
//                         };
//                         Navigator.pop(context, newTask);
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color.fromRGBO(79, 57, 246, 1),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       child: Text(
//                         '+ Create Task',
//                         style: TextStyle(color: Colors.white, fontSize: 16),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Container(
//                   margin: EdgeInsets.only(top: 8, bottom: 8),
//                   decoration: BoxDecoration(
//                     border: Border.all(color:Color.fromRGBO(229,231,235,1),),
//                     borderRadius: BorderRadius.circular(10)
//                   ),
//                   child: SizedBox(
//                     height: 50,
//                     width: double.infinity,
//                     child: TextButton(
//                       onPressed: () {},
//                       style: TextButton.styleFrom(
//                         backgroundColor: Colors.white,
//                       ),
//                       child: Text(
//                         'Cancel',
//                         style: TextStyle(
//                           color: Color.fromRGBO(54, 65, 83, 1),
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice_app/Widgets/CustomTextField.dart';
import 'package:practice_app/data/task_data.dart';
import 'package:practice_app/tasks.dart';

class CreateTask extends StatefulWidget {
  const CreateTask({super.key});
  @override
  State<CreateTask> createState() => _CreateTaskState();
}

class _CreateTaskState extends State<CreateTask> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController startdateController = TextEditingController();
  final TextEditingController enddateController = TextEditingController();
  final TextEditingController projectController = TextEditingController();
  final TextEditingController teamController = TextEditingController();
  String? selectedPriority;
  final TextEditingController assignController = TextEditingController();
  final TextEditingController statusController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();

  DateTime? selectedDate;
  final List<String> statuses = [
    "PENDING",
    "IN PROGRESS",
    "HOLD",
    "READY FOR QA",
    "QA",
    "CLIENT REVIEW",
    "DONE",
  ];
  Widget priorityOption(String title) {
    final isSelected = selectedPriority == title;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedPriority = title;
          });
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? Color.fromRGBO(202, 53, 0, 1)
                  : const Color.fromRGBO(209, 213, 220, 1),
              width: 1.2,
            ),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? Color.fromRGBO(202, 53, 0, 1) : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
  final Map<String, bool> requiredErrors = {};
  bool validateRequired(String key, String value) {
    final isEmpty = value.trim().isEmpty;

    setState(() {
      requiredErrors[key] = isEmpty;
    });

    return !isEmpty;
  }
  String selectedStatus = "PENDING"; // default
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: ListTile(
          title: Text(
            'Create New Task',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            'Add a new task to your workflow',
            style: TextStyle(color: Color.fromRGBO(74, 85, 101, 1)),
          ),
          trailing: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Image.asset(
                'assets/images/cross.png',
                width: 20,
                height: 20,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //  SCROLLABLE CONTENT
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      controller: titleController,
                      label: "Task Title",
                      required: true,
                      isError: requiredErrors["title"] == true,
                    ),
                    CustomTextField(
                      controller: projectController,
                      // icon: Icons.folder_copy_outlined,
                      leading: SvgPicture.asset('assets/svg/projects.svg', width: 22, height: 22, colorFilter: ColorFilter.mode(Color.fromRGBO(74, 85, 101, 1), BlendMode.srcIn,),),
                      label: "Project",
                      required: true,
                      isError: requiredErrors["title"] == true,
                    ),
                    CustomTextField(
                      controller: teamController,
                      leading: SvgPicture.asset('assets/svg/members.svg', width: 22, height: 22, colorFilter: ColorFilter.mode(Color.fromRGBO(74, 85, 101, 1), BlendMode.srcIn,),),
                      label: "Teams",
                      required: true,
                    ),
                    CustomTextField(
                      controller: assignController,
                      label: "Assign To",
                      leading: SvgPicture.asset('assets/svg/assignedtome.svg', width: 22, height: 22, colorFilter: ColorFilter.mode(Color.fromRGBO(74, 85, 101, 1), BlendMode.srcIn,),),
                      required: true,
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/svg/priority.svg',
                              width: 22,
                              height: 22,
                              colorFilter: const ColorFilter.mode(
                                Color.fromRGBO(74, 85, 101, 1),
                                BlendMode.srcIn,
                              ),
                            ),

                            const SizedBox(width: 8),

                            const Text(
                              "Priority",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(width: 2),

                            const Text(
                              "*",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        Row(
                          children: [
                            priorityOption("HIGH"),
                            priorityOption("MEDIUM"),
                            priorityOption("LOW"),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 7,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: const Text(
                            "Initial Status",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DropdownButton<String>(
                            value: selectedStatus,
                            isExpanded: true,
                            underline: const SizedBox(),
                            items: statuses.map((status) {
                              return DropdownMenuItem(
                                value: status,
                                child: Text(status),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedStatus = value!;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5,),
                    CustomTextField(
                      controller: startdateController,
                      label: "Start Date",
                      leading: Icon(Icons.calendar_today_outlined),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2005),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() {
                            selectedDate = picked;
                            startdateController.text =
                            "${picked.day}/${picked.month}/${picked.year}";
                          });
                        }
                      },
                    ),
                    CustomTextField(
                      controller: enddateController,
                      label: "Due Date",
                      leading: Icon(Icons.calendar_today_outlined),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2005),
                          lastDate: DateTime(2100),
                        );
                        if (picked != null) {
                          setState(() {
                            selectedDate = picked;
                            enddateController.text =
                            "${picked.day}/${picked.month}/${picked.year}";
                          });
                        }
                      },
                      required: true,
                    ),
                    CustomTextField(
                      controller: hoursController,
                      label: "Estimated Hours",
                      leading: Icon(Icons.access_time),
                    ),

                    const SizedBox(height: 10),
                    CustomTextField(
                      controller: descController,
                      label: "Description",
                      maxLines: 4,
                      leading: Icon(Icons.description_outlined),
                      hintText: 'Enter the Task in Detail...',
                    ),
                    CustomTextField(
                      controller: descController,
                      label: "Internal Note",
                      maxLines: 3,
                      leading: Icon(Icons.description_outlined),
                      hintText: 'Add private notes (visible to team only)...',
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.all(13),
                      // color: Color.fromRGBO(190, 219, 255, 0.3),
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(190, 219, 255, 0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Text('Note: ',
                              style: TextStyle(
                                color:Color.fromRGBO(25, 60, 184, 1),
                                fontWeight: FontWeight.w600,
                              )
                          ),
                          Text.rich(
                              TextSpan(
                                  children: [
                                    TextSpan(
                                        text: "Field are marked with ",
                                        style: TextStyle(
                                          color:Color.fromRGBO(25, 60, 184, 1),
                                        )
                                    ),
                                    TextSpan(
                                        text: "*",
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.red,
                                        )
                                    ),
                                    TextSpan(
                                        text:" are required",
                                        style: TextStyle(
                                          color:Color.fromRGBO(25, 60, 184, 1),
                                        )
                                    ),
                                  ]
                              )
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),

            // 🔽 BUTTONS (FIXED POSITION)
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 10, bottom: 10),
                  child: SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(

                      onPressed: () {
                        final isValid =
                        validateRequired("title", titleController.text) &
                        validateRequired("project", projectController.text) &
                        validateRequired("team", teamController.text) &
                        validateRequired("assign", assignController.text) &
                        validateRequired("due", enddateController.text) &
                        (selectedPriority != null);

                        if (selectedPriority == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Select priority")),
                          );
                          return;
                        }

                        if (!isValid) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please fill all required fields")),
                          );
                          return;
                        }

                        final newTask = {
                          "title": titleController.text,
                          "project": projectController.text,
                          "team": teamController.text,
                          "assign": assignController.text,
                          "priority": selectedPriority,
                          "status": selectedStatus,
                          "startDate": startdateController.text,
                          "endDate": enddateController.text,
                          "description": descController.text,
                          "user": "A",
                          "time": "0:00",
                        };
                        Navigator.pop(context, newTask);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(79, 57, 246, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        '+ Create Task',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 8, bottom: 8),
                  decoration: BoxDecoration(
                      border: Border.all(color:Color.fromRGBO(229,231,235,1),),
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color.fromRGBO(54, 65, 83, 1),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
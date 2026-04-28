// import 'package:flutter/material.dart';
// import 'package:practice_app/create_task.dart';
// import 'package:practice_app/Widgets/task_listview.dart';
// import 'package:practice_app/Widgets/task_boardview.dart';
// import 'package:practice_app/Models/workspace_model.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// class TaskScreen extends StatefulWidget {
//   final Workspace workspace;
//
//   const TaskScreen({super.key, required this.workspace});
//
//   @override
//   State<TaskScreen> createState() => _TaskScreenState();
// }
//
// class _TaskScreenState extends State<TaskScreen> {
//   // first change
//
//   List tasks = [];
//   List filteredTasks = [];
//   Future<void> fetchTasks() async {
//     final workspaceId = widget.workspace.id;
//
//     // TEMP STATIC (replace later with API)
//     tasks = [
//       {
//         "title": "Generate Thumbnails",
//         "project": "ProSchool",
//         "team": "Website team",
//         "priority": "HIGH",
//         "status": "PENDING",
//         "startDate": "1/2/2026",
//         "endDate": "2/6/2026",
//         "user": "A",
//       },
//       {
//         "title": "API Integration",
//         "project": "Internal",
//         "team": "Dev Team",
//         "priority": "MEDIUM",
//         "status": "IN PROGRESS",
//         "startDate": "1/5/2026",
//         "endDate": "2/10/2026",
//         "user": "C",
//       },
//     ];
//
//     filteredTasks = tasks;
//
//     setState(() {});
//   }
//
//   @override
//   //2nd change
//   void initState() {
//     super.initState();
//     filteredTasks = tasks;
//     fetchTasks();
//   }
//
//   String? selectedProject;
//   String? selectedTeam;
//   String? selectedPriority;
//
//   int getFilterCount() {
//     int count = 0;
//
//     if (selectedProject != null) count++;
//     if (selectedTeam != null) count++;
//     if (selectedPriority != null) count++;
//
//     return count;
//   }
//
//   void applyFilters() {
//     setState(() {
//       filteredTasks = tasks.where((task) {
//         final projectMatch =
//             selectedProject == null || task["project"] == selectedProject;
//
//         final teamMatch = selectedTeam == null || task["team"] == selectedTeam;
//
//         final priorityMatch =
//             selectedPriority == null || task["priority"] == selectedPriority;
//
//         return projectMatch && teamMatch && priorityMatch;
//       }).toList();
//     });
//   }
//
//   bool isBoardView = true; //
//   final List<String> statuses = [
//     "PENDING",
//     "IN PROGRESS",
//     "HOLD",
//     "READY FOR QA",
//     "QA",
//     "CLIENT REVIEW",
//     "DONE",
//   ];
//
//   List getTasksByStatus(String status) {
//     return filteredTasks.where((task) => task["status"] == status).toList();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         title: Row(
//           mainAxisSize: MainAxisSize.min,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             SvgPicture.asset('assets/images/logo.svg', width: 40, height: 40),
//             const SizedBox(width: 10),
//             Text(
//               widget.workspace.name,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//             ),
//           ],
//         ),
//         actions: const [
//           Padding(padding: EdgeInsets.all(15), child: Icon(Icons.menu)),
//         ],
//       ),
//
//       body: Column(
//         children: [
//           Divider(color: Color.fromRGBO(209, 213, 220, 1)),
//           // Header
//           ListTile(
//             title: Text(
//               'Tasks',
//               style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Text('Manage and track all your tasks'),
//           ),
//           // Add Task Button
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: GestureDetector(
//               onTap: () async {
//                 final newTask = await Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const CreateTask()),
//                 );
//
//                 if (!mounted) return;
//
//                 if (newTask != null) {
//                   setState(() {
//                     tasks.add(newTask);
//                     applyFilters();
//                   });
//                 }
//               },
//
//               child: Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(15),
//                 decoration: BoxDecoration(
//                   color: Color.fromRGBO(79, 57, 246, 1),
//                   borderRadius: BorderRadius.circular(15),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.add, color: Colors.white),
//                     SizedBox(width: 5),
//                     Text(
//                       'Add Task',
//                       style: TextStyle(color: Colors.white, fontSize: 18),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(15),
//               color: Color.fromRGBO(255, 255, 255, 1.0),
//               border: Border.all(color: Color.fromRGBO(10, 10, 10, 0.5)),
//             ),
//             margin: EdgeInsets.all(10),
//             padding: EdgeInsets.only(left: 5, top: 3, bottom: 3),
//             child: Row(
//               children: [
//                 Icon(
//                   Icons.search,
//                   color: Color.fromRGBO(10, 10, 10, 0.5),
//                   size: 29,
//                 ),
//                 SizedBox(width: 5),
//                 Expanded(
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: 'Search Tasks..',
//                       hintStyle: TextStyle(
//                         color: Color.fromRGBO(10, 10, 10, 0.5),
//                         fontSize: 22,
//                       ),
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 5),
//
//           // Toggle Buttons
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.all(5),
//                     decoration: BoxDecoration(
//                       color: Color.fromRGBO(243, 244, 246, 1),
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 isBoardView = true;
//                               });
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 10),
//                               decoration: BoxDecoration(
//                                 color: isBoardView
//                                     ? Colors.white
//                                     : Colors.transparent,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.grid_view,
//                                     color: isBoardView
//                                         ? Color.fromRGBO(79, 57, 246, 1)
//                                         : Colors.black54,
//                                   ),
//                                   const SizedBox(width: 5),
//                                   Text(
//                                     "Board",
//                                     style: TextStyle(
//                                       color: isBoardView
//                                           ? Color.fromRGBO(79, 57, 246, 1)
//                                           : Colors.black54,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 isBoardView = false;
//                               });
//                             },
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 10),
//                               decoration: BoxDecoration(
//                                 color: !isBoardView
//                                     ? Colors.white
//                                     : Colors.transparent,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.list,
//                                     color: !isBoardView
//                                         ? Color.fromRGBO(79, 57, 246, 1)
//                                         : Colors.black54,
//                                   ),
//                                   const SizedBox(width: 5),
//                                   Text(
//                                     "List",
//                                     style: TextStyle(
//                                       color: !isBoardView
//                                           ? Color.fromRGBO(79, 57, 246, 1)
//                                           : Colors.black54,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 /// Filter Button
//                 GestureDetector(
//                   onTap: () {
//                     showModalBottomSheet(
//                       context: context,
//                       backgroundColor: Colors.transparent,
//                       isScrollControlled: true,
//                       builder: (context) {
//                         return StatefulBuilder(
//                           builder: (context, setState) {
//                             return Container(
//                               margin: const EdgeInsets.fromLTRB(26, 26, 26, 26),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Padding(
//                                 padding: const EdgeInsets.all(26),
//                                 child: SingleChildScrollView(
//                                   child: Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     crossAxisAlignment:
//                                     CrossAxisAlignment.start,
//                                     children: [
//                                       // HEADER
//                                       Row(
//                                         children: [
//                                           Expanded(
//                                             child: ListTile(
//                                               contentPadding: EdgeInsets.zero,
//                                               leading: Container(
//                                                 padding: const EdgeInsets.all(
//                                                   9,
//                                                 ),
//                                                 decoration: BoxDecoration(
//                                                   color: const Color.fromRGBO(
//                                                     224,
//                                                     231,
//                                                     255,
//                                                     1,
//                                                   ),
//                                                   borderRadius:
//                                                   BorderRadius.circular(10),
//                                                 ),
//                                                 child: const Icon(
//                                                   Icons.tune,
//                                                   color: Color.fromRGBO(
//                                                     79,
//                                                     57,
//                                                     246,
//                                                     1,
//                                                   ),
//                                                 ),
//                                               ),
//                                               title: const Text('Filter Task'),
//                                               subtitle: const Text(
//                                                 'Refine your task list with advanced filters',
//                                               ),
//                                             ),
//                                           ),
//                                           IconButton(
//                                             icon: const Icon(
//                                               Icons.cancel_outlined,
//                                             ),
//                                             onPressed: () =>
//                                                 Navigator.pop(context),
//                                           ),
//                                         ],
//                                       ),
//
//                                       const SizedBox(height: 20),
//
//                                       /// 👉 KEEP YOUR FULL FILTER UI HERE
//                                       /// (Projects, Teams, Priority EXACT SAME CODE)
//                                       const Text(
//                                         'Projects',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 12),
//
//                                       Column(
//                                         children: [
//                                           Row(
//                                             children: [
//                                               Expanded(
//                                                 child: _projectBox(
//                                                   label: 'ProSchools',
//                                                   selected:
//                                                   selectedProject ==
//                                                       'ProSchools',
//                                                   onTap: () {
//                                                     setState(() {
//                                                       selectedProject =
//                                                       'ProSchools';
//                                                     });
//                                                   },
//                                                 ),
//                                               ),
//                                               const SizedBox(width: 10),
//                                               Expanded(
//                                                 child: _projectBox(
//                                                   label:
//                                                   'Marketing Campaign Q1',
//                                                   selected:
//                                                   selectedProject ==
//                                                       'Marketing Campaign Q1',
//                                                   onTap: () {
//                                                     setState(() {
//                                                       selectedProject =
//                                                       'Marketing Campaign Q1';
//                                                     });
//                                                   },
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//
//                                           const SizedBox(height: 10),
//
//                                           Row(
//                                             children: [
//                                               Expanded(
//                                                 child: _projectBox(
//                                                   label:
//                                                   'Mobile App Development',
//                                                   selected:
//                                                   selectedProject ==
//                                                       'Mobile App Development',
//                                                   onTap: () {
//                                                     setState(() {
//                                                       selectedProject =
//                                                       'Mobile App Development';
//                                                     });
//                                                   },
//                                                 ),
//                                               ),
//                                               const SizedBox(width: 10),
//                                               Expanded(
//                                                 child: _projectBox(
//                                                   label:
//                                                   'Internal Tasks & Operations',
//                                                   selected:
//                                                   selectedProject ==
//                                                       'Internal Tasks & Operations',
//                                                   onTap: () {
//                                                     setState(() {
//                                                       selectedProject =
//                                                       'Internal Tasks & Operations';
//                                                     });
//                                                   },
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                       const SizedBox(height: 20),
//
//                                       const Text(
//                                         'Teams',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 12),
//
//                                       Column(
//                                         children: [
//                                           /// ROW 1
//                                           Row(
//                                             children: [
//                                               Expanded(
//                                                 child: _buildSelectableBox(
//                                                   label:
//                                                   'proschool.io Website team',
//                                                   selected:
//                                                   selectedTeam ==
//                                                       'proschool.io Website team',
//                                                   onTap: () {
//                                                     setState(() {
//                                                       selectedTeam =
//                                                       'proschool.io Website team';
//                                                     });
//                                                   },
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//
//                                           const SizedBox(height: 10),
//
//                                           /// ROW 2
//                                           Row(
//                                             children: [
//                                               Expanded(
//                                                 child: _buildSelectableBox(
//                                                   label:
//                                                   'Media Production & Marketing Team',
//                                                   selected:
//                                                   selectedTeam ==
//                                                       'Media Production & Marketing Team',
//                                                   onTap: () {
//                                                     setState(() {
//                                                       selectedTeam =
//                                                       'Media Production & Marketing Team';
//                                                     });
//                                                   },
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ],
//                                       ),
//                                       const SizedBox(height: 20),
//
//                                       const Text(
//                                         'Priority',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//
//                                       const SizedBox(height: 12),
//
//                                       Row(
//                                         children: [
//                                           Expanded(
//                                             child: _buildSelectableBox(
//                                               label: 'High',
//                                               selected:
//                                               selectedPriority == 'High',
//                                               onTap: () {
//                                                 setState(() {
//                                                   selectedPriority = 'High';
//                                                 });
//                                               },
//                                             ),
//                                           ),
//                                           const SizedBox(width: 12),
//                                           Expanded(
//                                             child: _buildSelectableBox(
//                                               label: 'Medium',
//                                               selected:
//                                               selectedPriority == 'Medium',
//                                               onTap: () {
//                                                 setState(() {
//                                                   selectedPriority = 'Medium';
//                                                 });
//                                               },
//                                             ),
//                                           ),
//                                           const SizedBox(width: 12),
//                                           Expanded(
//                                             child: _buildSelectableBox(
//                                               label: 'Low',
//                                               selected:
//                                               selectedPriority == 'Low',
//                                               onTap: () {
//                                                 setState(() {
//                                                   selectedPriority = 'Low';
//                                                 });
//                                               },
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//
//                                       const SizedBox(height: 15),
//                                       Row(
//                                         mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           // CLEAR ALL (TEXT)
//                                           GestureDetector(
//                                             onTap: () {
//                                               setState(() {
//                                                 selectedProject = null;
//                                                 selectedTeam = null;
//                                                 selectedPriority = null;
//                                               });
//
//                                               applyFilters();
//                                             },
//                                             child: const Text(
//                                               "Clear all\n filters",
//                                               style: TextStyle(
//                                                 fontSize: 15,
//                                                 color: Colors.black54,
//                                               ),
//                                             ),
//                                           ),
//
//                                           // RIGHT SIDE BUTTONS (RESPONSIVE)
//                                           Flexible(
//                                             child: Row(
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 // CANCEL
//                                                 Expanded(
//                                                   child: Container(
//                                                     height: 80,
//                                                     width: 80,
//                                                     // 👈 FIXED HEIGHT (bigger like design)
//                                                     margin:
//                                                     const EdgeInsets.all(
//                                                       10,
//                                                     ),
//                                                     decoration: BoxDecoration(
//                                                       color:
//                                                       Colors.grey.shade100,
//                                                       borderRadius:
//                                                       BorderRadius.circular(
//                                                         16,
//                                                       ),
//                                                       border: Border.all(
//                                                         color: Colors
//                                                             .grey
//                                                             .shade300,
//                                                       ),
//                                                     ),
//                                                     child: InkWell(
//                                                       borderRadius:
//                                                       BorderRadius.circular(
//                                                         16,
//                                                       ),
//                                                       onTap: () {
//                                                         Navigator.pop(context);
//                                                       },
//                                                       child: const Center(
//                                                         child: Text(
//                                                           "Cancel",
//                                                           style: TextStyle(
//                                                             fontSize: 16,
//                                                             fontWeight:
//                                                             FontWeight.w500,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//
//                                                 /// APPLY
//                                                 Expanded(
//                                                   child: Container(
//                                                     height: 80,
//                                                     // 👈 SAME HEIGHT
//                                                     padding: EdgeInsets.all(8),
//                                                     width: 80,
//                                                     decoration: BoxDecoration(
//                                                       borderRadius:
//                                                       BorderRadius.circular(
//                                                         12,
//                                                       ),
//                                                       gradient:
//                                                       const LinearGradient(
//                                                         colors: [
//                                                           Color(0xFF5B4DFF),
//                                                           Color(0xFF6A5CFF),
//                                                         ],
//                                                       ),
//                                                       boxShadow: [
//                                                         BoxShadow(
//                                                           color: Colors.black12,
//                                                           blurRadius: 8,
//                                                           offset: Offset(0, 4),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                     child: InkWell(
//                                                       borderRadius:
//                                                       BorderRadius.circular(
//                                                         16,
//                                                       ),
//                                                       onTap: () {
//                                                         Navigator.pop(context, {
//                                                           "project":
//                                                           selectedProject,
//                                                           "team": selectedTeam,
//                                                           "priority":
//                                                           selectedPriority,
//                                                         });
//
//                                                         applyFilters();
//                                                       },
//                                                       child: Center(
//                                                         child: Text(
//                                                           "Apply \nFilters (${getFilterCount()})",
//                                                           textAlign:
//                                                           TextAlign.center,
//                                                           style:
//                                                           const TextStyle(
//                                                             color: Colors
//                                                                 .white,
//                                                             fontSize: 15,
//                                                             fontWeight:
//                                                             FontWeight
//                                                                 .bold,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         );
//                       },
//                     ).then((result) {
//                       if (result != null) {
//                         setState(() {
//                           selectedProject = result["project"];
//                           selectedTeam = result["team"];
//                           selectedPriority = result["priority"];
//                         });
//                       }
//                     });
//                   },
//                   child: Stack(
//                     children: [
//                       Container(
//                         margin: const EdgeInsets.all(3),
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: const Icon(Icons.tune),
//                       ),
//
//                       if (getFilterCount() > 0)
//                         Positioned(
//                           right: 0,
//                           top: 0,
//                           child: Container(
//                             padding: const EdgeInsets.all(5),
//                             decoration: const BoxDecoration(
//                               color:Color.fromRGBO(79, 57, 246, 1),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Text(
//                               getFilterCount().toString(),
//                               // 👈 AUTO UPDATE
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 10,
//                               ),
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 5),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Row(
//               children: [
//                 Text(
//                   "Active Filters: ",
//                   style: TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedProject = null;
//                       selectedTeam = null;
//                       selectedPriority = null;
//                     });
//                   },
//                   child: Text(
//                     "Clear all",
//                     style: TextStyle(
//                       decoration: TextDecoration.underline,
//                       color: Colors.grey[700],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 7),
//
//           /// 🔹 MAIN CONTENT (FIXED)
//           Expanded(
//             child: isBoardView
//                 ? SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Container(
//                 // margin: EdgeInsets.ON(5),
//                 decoration: BoxDecoration(
//                   color: Color(0XFFE5E7EB),
//                 ),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: statuses.map((status) {
//                     final tasksByStatus = getTasksByStatus(status);
//
//                     return DragTarget<Map>(
//                       onAccept: (draggedTask) {
//                         setState(() {
//                           draggedTask["status"] =
//                               status; // 🔥 CHANGE COLUMN
//                           applyFilters();
//                         });
//                       },
//                       builder: (context, candidateData, rejectedData) {
//                         return statusColumn(
//                           title: status,
//                           count: tasksByStatus.length,
//                           tasks: tasksByStatus.map((task) {
//                             return Draggable(
//                               data: task,
//                               feedback: Material(
//                                 child: SizedBox(
//                                   width: 250,
//                                   child: taskCard(
//                                     title: task["title"],
//                                     project: task["project"],
//                                     team: task["team"],
//                                     priority: task["priority"],
//                                     time: "0:00",
//                                     user: task["user"] ?? "A",
//                                     startDate: task["startDate"],
//                                     endDate: task["endDate"],
//                                     status: task["status"],
//
//                                     onStatusChange: (newStatus) {
//                                       setState(() {
//                                         task["status"] = newStatus; // 🔥 MOVE TASK
//                                         applyFilters();             // 🔥 UPDATE UI
//                                       });
//                                     },
//                                   ),
//                                 ),
//                               ),
//                               childWhenDragging: Opacity(
//                                 opacity: 0.3,
//                                 child: taskCard(
//                                   title: task["title"],
//                                   project: task["project"],
//                                   team: task["team"],
//                                   priority: task["priority"],
//                                   time: "0:00",
//                                   user: task["user"] ?? "A",
//                                   startDate: task["startDate"],
//                                   endDate: task["endDate"],
//                                   status: task["status"],
//
//                                   onStatusChange: (newStatus) {
//                                     setState(() {
//                                       task["status"] = newStatus; // 🔥 MOVE TASK
//                                       applyFilters();             // 🔥 UPDATE UI
//                                     });
//                                   },
//                                 ),
//                               ),
//                               child: taskCard(
//                                 title: task["title"],
//                                 project: task["project"],
//                                 team: task["team"],
//                                 priority: task["priority"],
//                                 time: task["time"] ?? "0:00",
//                                 user: task["user"] ?? "A",
//                                 startDate: task["startDate"],
//                                 endDate: task["endDate"],
//                                 status: task["status"],
//
//                                 onStatusChange: (newStatus) {
//                                   setState(() {
//                                     task["status"] = newStatus; // 🔥 MOVE TASK
//                                     applyFilters();             // 🔥 UPDATE UI
//                                   });
//                                 },
//                               ),
//                             );
//                           }).toList(),
//                         );
//                       },
//                     );
//                   }).toList(),
//                 ),
//               ),
//             )
//                 : SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   headerRow(),
//                   Divider(height: 1),
//
//                   ...filteredTasks.map((task) {
//                     return taskRow(
//                       title: task["title"],
//                       project: task["project"],
//                       team: task["team"],
//                       priority: task["priority"],
//                       status: task["status"],
//                       // ✅ IMPORTANT
//                       startDate: task["startDate"],
//                       endDate: task["endDate"],
//                       time: task["time"] ?? "0:00",
//                       user: task["user"] ?? "A",
//                       userName: task["user"] ?? "User",
//                     );
//                   }).toList(),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// Widget _buildSelectableBox({
//   required String label,
//   required bool selected,
//   required VoidCallback onTap,
// }) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: selected ? const Color.fromRGBO(224, 231, 255, 1) : Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         border: Border.all(
//           color: selected
//               ? const Color.fromRGBO(79, 57, 246, 1)
//               : const Color.fromRGBO(209, 213, 220, 1),
//         ),
//       ),
//       child: Text(
//         label,
//         textAlign: TextAlign.center,
//         style: TextStyle(
//           color: selected ? const Color.fromRGBO(79, 57, 246, 1) : Colors.black,
//           fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
//         ),
//       ),
//     ),
//   );
// }
//
// Widget _projectBox({
//   required String label,
//   required bool selected,
//   required VoidCallback onTap,
// }) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       height: 100,
//       padding: const EdgeInsets.all(20),
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: selected ? const Color.fromRGBO(224, 231, 255, 1) : Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         border: Border.all(
//           color: selected
//               ? const Color.fromRGBO(79, 57, 246, 1)
//               : const Color.fromRGBO(209, 213, 220, 1),
//         ),
//       ),
//       child: Text(
//         label,
//         textAlign: TextAlign.center,
//         style: TextStyle(
//           color: selected ? const Color.fromRGBO(79, 57, 246, 1) : Colors.black,
//           fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
//         ),
//       ),
//     ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:practice_app/create_task.dart';
import 'package:practice_app/Widgets/task_listview.dart';
import 'package:practice_app/Widgets/task_boardview.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class TaskScreen extends StatefulWidget {
  final Workspace workspace;

  const TaskScreen({super.key, required this.workspace});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  // first change
  // List apiTasks = data is List ? data : data["tasks"] ?? [];
  List tasks = [];
  List filteredTasks = [];
  Future<void> fetchTasks() async {
    final workspaceId = widget.workspace.id;

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("access");

      final response = await http.get(
        Uri.parse("https://zemoworks.com/api/task-lists/$workspaceId/"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("TASK STATUS: ${response.statusCode}");
      print("TASK BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // IMPORTANT: API may return "tasks" or direct list
        List apiTasks = data["tasks"] ?? [];

        setState(() {
          tasks = apiTasks.map((task) {
            return {
              "id": task["id"],
              "title": task["title"],
              "project": widget.workspace.name,
              "team": "Team",
              "priority": task["priority"],
              "status": task["status"],
              "startDate": task["start_date"],
              "endDate": task["due_date"],
              "user": "A",
              "time": task["hours_spent"].toString(),
            };
          }).toList();

          filteredTasks = tasks;
        });
      } else {
        print("Failed to load tasks");
      }
    } catch (e) {
      print("ERROR: $e");
    }
  }

  @override
  //2nd change
  @override
  void initState() {
    super.initState();
    fetchTasks();
  }

  String? selectedProject;
  String? selectedTeam;
  String? selectedPriority;

  int getFilterCount() {
    int count = 0;

    if (selectedProject != null) count++;
    if (selectedTeam != null) count++;
    if (selectedPriority != null) count++;

    return count;
  }

  void applyFilters() {
    setState(() {
      filteredTasks = tasks.where((task) {
        final projectMatch =
            selectedProject == null || task["project"] == selectedProject;

        final teamMatch = selectedTeam == null || task["team"] == selectedTeam;

        final priorityMatch =
            selectedPriority == null || task["priority"] == selectedPriority;

        return projectMatch && teamMatch && priorityMatch;
      }).toList();
    });
  }

  bool isBoardView = true; //
  final List<String> statuses = [
    "PENDING",
    "IN PROGRESS",
    "HOLD",
    "READY FOR QA",
    "QA",
    "CLIENT REVIEW",
    "DONE",
  ];

  List getTasksByStatus(String status) {
    return filteredTasks.where((task) => task["status"] == status).toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/images/logo.svg', width: 40, height: 40),
            const SizedBox(width: 10),
            Text(
              widget.workspace.name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: const [
          Padding(padding: EdgeInsets.all(15), child: Icon(Icons.menu)),
        ],
      ),

      body: Column(
        children: [
          Divider(color: Color.fromRGBO(209, 213, 220, 1)),
          // Header
          ListTile(
            title: Text(
              'Tasks',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Manage and track all your tasks'),
          ),
          // Add Task Button
          Padding(
            padding: const EdgeInsets.all(10),
            child: GestureDetector(
              onTap: () async {
                final newTask = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CreateTask()),
                );

                if (!mounted) return;

                if (newTask != null) {
                  setState(() {
                    tasks.add(newTask);
                    applyFilters();
                  });
                }
              },

              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(79, 57, 246, 1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white),
                    SizedBox(width: 5),
                    Text(
                      'Add Task',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color.fromRGBO(255, 255, 255, 1.0),
              border: Border.all(color: Color.fromRGBO(10, 10, 10, 0.5)),
            ),
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.only(left: 5, top: 3, bottom: 3),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: Color.fromRGBO(10, 10, 10, 0.5),
                  size: 29,
                ),
                SizedBox(width: 5),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search Tasks..',
                      hintStyle: TextStyle(
                        color: Color.fromRGBO(10, 10, 10, 0.5),
                        fontSize: 22,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),

          // Toggle Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(243, 244, 246, 1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isBoardView = true;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isBoardView
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.grid_view,
                                    color: isBoardView
                                        ? Color.fromRGBO(79, 57, 246, 1)
                                        : Colors.black54,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "Board",
                                    style: TextStyle(
                                      color: isBoardView
                                          ? Color.fromRGBO(79, 57, 246, 1)
                                          : Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isBoardView = false;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: !isBoardView
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.list,
                                    color: !isBoardView
                                        ? Color.fromRGBO(79, 57, 246, 1)
                                        : Colors.black54,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "List",
                                    style: TextStyle(
                                      color: !isBoardView
                                          ? Color.fromRGBO(79, 57, 246, 1)
                                          : Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ),
                  ),
                ),

                /// Filter Button
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      isScrollControlled: true,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, setState) {
                            return Container(
                              margin: const EdgeInsets.fromLTRB(26, 26, 26, 26),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(26),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      // HEADER
                                      Row(
                                        children: [
                                          Expanded(
                                            child: ListTile(
                                              contentPadding: EdgeInsets.zero,
                                              leading: Container(
                                                padding: const EdgeInsets.all(
                                                  9,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: const Color.fromRGBO(
                                                    224,
                                                    231,
                                                    255,
                                                    1,
                                                  ),
                                                  borderRadius:
                                                  BorderRadius.circular(10),
                                                ),
                                                child: const Icon(
                                                  Icons.tune,
                                                  color: Color.fromRGBO(
                                                    79,
                                                    57,
                                                    246,
                                                    1,
                                                  ),
                                                ),
                                              ),
                                              title: const Text('Filter Task'),
                                              subtitle: const Text(
                                                'Refine your task list with advanced filters',
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.cancel_outlined,
                                            ),
                                            onPressed: () =>
                                                Navigator.pop(context),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 20),

                                      /// 👉 KEEP YOUR FULL FILTER UI HERE
                                      /// (Projects, Teams, Priority EXACT SAME CODE)
                                      const Text(
                                        'Projects',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _projectBox(
                                                  label: 'ProSchools',
                                                  selected:
                                                  selectedProject ==
                                                      'ProSchools',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedProject =
                                                      'ProSchools';
                                                    });
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: _projectBox(
                                                  label:
                                                  'Marketing Campaign Q1',
                                                  selected:
                                                  selectedProject ==
                                                      'Marketing Campaign Q1',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedProject =
                                                      'Marketing Campaign Q1';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 10),

                                          Row(
                                            children: [
                                              Expanded(
                                                child: _projectBox(
                                                  label:
                                                  'Mobile App Development',
                                                  selected:
                                                  selectedProject ==
                                                      'Mobile App Development',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedProject =
                                                      'Mobile App Development';
                                                    });
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: _projectBox(
                                                  label:
                                                  'Internal Tasks & Operations',
                                                  selected:
                                                  selectedProject ==
                                                      'Internal Tasks & Operations',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedProject =
                                                      'Internal Tasks & Operations';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 20),

                                      const Text(
                                        'Teams',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      Column(
                                        children: [
                                          /// ROW 1
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label:
                                                  'proschool.io Website team',
                                                  selected:
                                                  selectedTeam ==
                                                      'proschool.io Website team',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedTeam =
                                                      'proschool.io Website team';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 10),

                                          /// ROW 2
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label:
                                                  'Media Production & Marketing Team',
                                                  selected:
                                                  selectedTeam ==
                                                      'Media Production & Marketing Team',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedTeam =
                                                      'Media Production & Marketing Team';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 20),

                                      const Text(
                                        'Priority',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 12),

                                      Row(
                                        children: [
                                          Expanded(
                                            child: _buildSelectableBox(
                                              label: 'High',
                                              selected:
                                              selectedPriority == 'High',
                                              onTap: () {
                                                setState(() {
                                                  selectedPriority = 'High';
                                                });
                                              },
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: _buildSelectableBox(
                                              label: 'Medium',
                                              selected:
                                              selectedPriority == 'Medium',
                                              onTap: () {
                                                setState(() {
                                                  selectedPriority = 'Medium';
                                                });
                                              },
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: _buildSelectableBox(
                                              label: 'Low',
                                              selected:
                                              selectedPriority == 'Low',
                                              onTap: () {
                                                setState(() {
                                                  selectedPriority = 'Low';
                                                });
                                              },
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 15),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          // CLEAR ALL (TEXT)
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                selectedProject = null;
                                                selectedTeam = null;
                                                selectedPriority = null;
                                              });

                                              applyFilters();
                                            },
                                            child: const Text(
                                              "Clear all\n filters",
                                              style: TextStyle(
                                                fontSize: 15,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ),

                                          // RIGHT SIDE BUTTONS (RESPONSIVE)
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                // CANCEL
                                                Expanded(
                                                  child: Container(
                                                    height: 80,
                                                    width: 80,
                                                    // 👈 FIXED HEIGHT (bigger like design)
                                                    margin:
                                                    const EdgeInsets.all(
                                                      10,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color:
                                                      Colors.grey.shade100,
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                        16,
                                                      ),
                                                      border: Border.all(
                                                        color: Colors
                                                            .grey
                                                            .shade300,
                                                      ),
                                                    ),
                                                    child: InkWell(
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                        16,
                                                      ),
                                                      onTap: () {
                                                        Navigator.pop(context);
                                                      },
                                                      child: const Center(
                                                        child: Text(
                                                          "Cancel",
                                                          style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                                /// APPLY
                                                Expanded(
                                                  child: Container(
                                                    height: 80,
                                                    // 👈 SAME HEIGHT
                                                    padding: EdgeInsets.all(8),
                                                    width: 80,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                        12,
                                                      ),
                                                      gradient:
                                                      const LinearGradient(
                                                        colors: [
                                                          Color(0xFF5B4DFF),
                                                          Color(0xFF6A5CFF),
                                                        ],
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black12,
                                                          blurRadius: 8,
                                                          offset: Offset(0, 4),
                                                        ),
                                                      ],
                                                    ),
                                                    child: InkWell(
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                        16,
                                                      ),
                                                      onTap: () {
                                                        Navigator.pop(context, {
                                                          "project":
                                                          selectedProject,
                                                          "team": selectedTeam,
                                                          "priority":
                                                          selectedPriority,
                                                        });

                                                        applyFilters();
                                                      },
                                                      child: Center(
                                                        child: Text(
                                                          "Apply \nFilters (${getFilterCount()})",
                                                          textAlign:
                                                          TextAlign.center,
                                                          style:
                                                          const TextStyle(
                                                            color: Colors
                                                                .white,
                                                            fontSize: 15,
                                                            fontWeight:
                                                            FontWeight
                                                                .bold,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ).then((result) {
                      if (result != null) {
                        setState(() {
                          selectedProject = result["project"];
                          selectedTeam = result["team"];
                          selectedPriority = result["priority"];
                        });
                      }
                    });
                  },
                  child: Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(3),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.tune),
                      ),

                      if (getFilterCount() > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(
                              color:Color.fromRGBO(79, 57, 246, 1),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              getFilterCount().toString(),
                              // 👈 AUTO UPDATE
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text(
                  "Active Filters: ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedProject = null;
                      selectedTeam = null;
                      selectedPriority = null;
                    });
                  },
                  child: Text(
                    "Clear all",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 7),

          /// 🔹 MAIN CONTENT (FIXED)
          Expanded(
            child: isBoardView
                ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                // margin: EdgeInsets.ON(5),
                decoration: BoxDecoration(
                  color: Color(0XFFE5E7EB),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: statuses.map((status) {
                    final tasksByStatus = getTasksByStatus(status);

                    return DragTarget<Map>(
                      onAccept: (draggedTask) {
                        setState(() {
                          draggedTask["status"] =
                              status; // 🔥 CHANGE COLUMN
                          applyFilters();
                        });
                      },
                      builder: (context, candidateData, rejectedData) {
                        return statusColumn(
                          title: status,
                          count: tasksByStatus.length,
                          tasks: tasksByStatus.map((task) {
                            return Draggable(
                              data: task,
                              feedback: Material(
                                child: SizedBox(
                                  width: 250,
                                  child: taskCard(
                                    title: task["title"],
                                    project: task["project"],
                                    team: task["team"],
                                    priority: task["priority"],
                                    time: "0:00",
                                    user: task["user"] ?? "A",
                                    startDate: task["startDate"],
                                    endDate: task["endDate"],
                                    status: task["status"],

                                    onStatusChange: (newStatus) {
                                      setState(() {
                                        task["status"] = newStatus; // 🔥 MOVE TASK
                                        applyFilters();             // 🔥 UPDATE UI
                                      });
                                    },
                                  ),
                                ),
                              ),
                              childWhenDragging: Opacity(
                                opacity: 0.3,
                                child: taskCard(
                                  title: task["title"],
                                  project: task["project"],
                                  team: task["team"],
                                  priority: task["priority"],
                                  time: "0:00",
                                  user: task["user"] ?? "A",
                                  startDate: task["startDate"],
                                  endDate: task["endDate"],
                                  status: task["status"],

                                  onStatusChange: (newStatus) {
                                    setState(() {
                                      task["status"] = newStatus; // 🔥 MOVE TASK
                                      applyFilters();             // 🔥 UPDATE UI
                                    });
                                  },
                                ),
                              ),
                              child: taskCard(
                                title: task["title"],
                                project: task["project"],
                                team: task["team"],
                                priority: task["priority"],
                                time: task["time"] ?? "0:00",
                                user: task["user"] ?? "A",
                                startDate: task["startDate"],
                                endDate: task["endDate"],
                                status: task["status"],

                                onStatusChange: (newStatus) {
                                  setState(() {
                                    task["status"] = newStatus; // 🔥 MOVE TASK
                                    applyFilters();             // 🔥 UPDATE UI
                                  });
                                },
                              ),
                            );
                          }).toList(),
                        );
                      },
                    );
                  }).toList(),
                ),
              ),
            )
                : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  headerRow(),
                  Divider(height: 1),

                  ...filteredTasks.map((task) {
                    return taskRow(
                      title: task["title"],
                      project: task["project"],
                      team: task["team"],
                      priority: task["priority"],
                      status: task["status"],
                      // ✅ IMPORTANT
                      startDate: task["startDate"],
                      endDate: task["endDate"],
                      time: task["time"] ?? "0:00",
                      user: task["user"] ?? "A",
                      userName: task["user"] ?? "User",
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildSelectableBox({
  required String label,
  required bool selected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? const Color.fromRGBO(224, 231, 255, 1) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: selected
              ? const Color.fromRGBO(79, 57, 246, 1)
              : const Color.fromRGBO(209, 213, 220, 1),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: selected ? const Color.fromRGBO(79, 57, 246, 1) : Colors.black,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    ),
  );
}

Widget _projectBox({
  required String label,
  required bool selected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 100,
      padding: const EdgeInsets.all(20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? const Color.fromRGBO(224, 231, 255, 1) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: selected
              ? const Color.fromRGBO(79, 57, 246, 1)
              : const Color.fromRGBO(209, 213, 220, 1),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: selected ? const Color.fromRGBO(79, 57, 246, 1) : Colors.black,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    ),
  );
}

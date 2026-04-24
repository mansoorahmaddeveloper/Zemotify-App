// first code without selecting functionalities
// import 'package:flutter/material.dart';
// void main(){
//   runApp(
//     MaterialApp(
//       home: Filters(),
//     ),
//   );
// }
// class Filters extends StatelessWidget {
//   const Filters({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 100,
//         backgroundColor: Colors.white,
//         title: ListTile(
//           leading: Icon(Icons.tune,color: Color.fromRGBO(79, 57, 246, 1)),
//           title: Text('Filter Task'),
//           subtitle: Text('Refine your task list with advanced filters') ,
//           trailing: Icon(Icons.cancel_outlined),
//         ),
//
//       ),
//       body: TextButton(onPressed: (){
//         showModalBottomSheet(
//           context: context,
//           backgroundColor: Colors.transparent,
//           isScrollControlled: true,
//           builder: (context) {
//             return Container(
//               margin: const EdgeInsets.fromLTRB(26, 26, 26, 26), // space from all sides
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(26),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Expanded(
//                           child: ListTile(
//                             contentPadding: EdgeInsets.zero, // ⭐ IMPORTANT FIX
//                             leading: Container(
//                               padding: const EdgeInsets.all(9),
//                               decoration: BoxDecoration(
//                                 color: const Color.fromRGBO(224, 231, 255, 1),
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: const Icon(Icons.tune,
//                                   color: Color.fromRGBO(79, 57, 246, 1)),
//                             ),
//                             title: const Text('Filter Task'),
//                             subtitle: const Text('Refine your task list with advanced filters'),
//                           ),
//                         ),
//                         const Icon(Icons.cancel_outlined),
//                       ],
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(top: 26),
//                       child: Text(
//                         'Projects',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             // margin: const EdgeInsets.all(7),
//                             padding: const EdgeInsets.all(30),
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: const Text('ProSchools'),
//                           ),
//                         ),
//                         const SizedBox(width: 7),
//                         Expanded(
//                           child: Container(
//                             // margin: const EdgeInsets.all(7),
//                             padding: const EdgeInsets.all(20),
//                             alignment: Alignment.center,
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: const Text('Marketing Campaign Q1'),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             // margin: EdgeInsets.all(7),
//                             padding: EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//
//                             ),
//                             child: Text('Mobile App Development'),
//                           ),
//                         ),
//                         SizedBox(width: 5,),
//                         Expanded(
//                           child: Container(
//                             // margin: EdgeInsets.all(7),
//                             padding: EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: Text('Internal Tasks & Operations',
//                               textAlign: TextAlign.left,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     // SizedBox(height: 12),
//                     Padding(
//                       padding: const EdgeInsets.only(top: 26,bottom: 4),
//                       child: Text(
//                         'Teams',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             // margin: EdgeInsets.all(7),
//                             padding: EdgeInsets.only(top: 20,bottom: 20,left: 10),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//
//                             ),
//                             child: Center(child: Text('proschool.io Website team')),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             // margin: EdgeInsets.all(7),
//                             // width: double.infinity,
//                             padding: EdgeInsets.all(20),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: Center(child: Text('Media Production & Marketing Team')),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(top: 26,bottom: 4),
//                       child: Text(
//                         'Priority',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: const Center(child: Text('High')),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: const Center(child: Text('Medium')),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(15),
//                               border: Border.all(
//                                 color: const Color.fromRGBO(209, 213, 220, 1),
//                               ),
//                             ),
//                             child: const Center(child: Text('Low')),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       }, child: Text('Press button to see UI'),
//       ),
//     );
//   }
// }
//

// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(
//     const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Filters(),
//     ),
//   );
// }
//
// class Filters extends StatefulWidget {
//   const Filters({super.key});
//
//   @override
//   State<Filters> createState() => _FiltersState();
// }
//
// class _FiltersState extends State<Filters> {
//   String? selectedProject;
//   String? selectedTeam;
//   String? selectedPriority;
//
//   void openFilterSheet() async {
//     final result = await showModalBottomSheet<Map<String, String?>>(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setModalState) {
//             Widget buildTile({
//               required String title,
//               required bool selected,
//               required VoidCallback onTap,
//             }) {
//               return InkWell(
//                 onTap: onTap,
//                 child: Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: selected ? const Color(0xFFE0E7FF) : Colors.white,
//                     borderRadius: BorderRadius.circular(15),
//                     border: Border.all(
//                       color: selected
//                           ? const Color(0xFF4F39F6)
//                           : const Color(0xFFD1D5DC),
//                     ),
//                   ),
//                   child: Center(
//                     child: Text(
//                       title,
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         fontWeight:
//                         selected ? FontWeight.bold : FontWeight.normal,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }
//
//             return Container(
//               margin: const EdgeInsets.all(20),
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// HEADER
//                     const ListTile(
//                       leading: Icon(Icons.tune,
//                           color: Color.fromRGBO(79, 57, 246, 1)),
//                       title: Text("Filter Task"),
//                       subtitle: Text("Refine your task list"),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// PROJECTS
//                     const Text("Projects",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//
//                     const SizedBox(height: 10),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: buildTile(
//                             title: "ProSchools",
//                             selected: selectedProject == "ProSchools",
//                             onTap: () => setModalState(() {
//                               selectedProject = "ProSchools";
//                             }),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: buildTile(
//                             title: "Marketing Q1",
//                             selected:
//                             selectedProject == "Marketing Q1",
//                             onTap: () => setModalState(() {
//                               selectedProject = "Marketing Q1";
//                             }),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: buildTile(
//                             title: "Mobile App Dev",
//                             selected:
//                             selectedProject == "Mobile App Dev",
//                             onTap: () => setModalState(() {
//                               selectedProject = "Mobile App Dev";
//                             }),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: buildTile(
//                             title: "Internal Ops",
//                             selected:
//                             selectedProject == "Internal Ops",
//                             onTap: () => setModalState(() {
//                               selectedProject = "Internal Ops";
//                             }),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// TEAMS
//                     const Text("Teams",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//
//                     const SizedBox(height: 10),
//
//                     buildTile(
//                       title: "Website Team",
//                       selected: selectedTeam == "Website Team",
//                       onTap: () => setModalState(() {
//                         selectedTeam = "Website Team";
//                       }),
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     buildTile(
//                       title: "Media & Marketing",
//                       selected: selectedTeam == "Media & Marketing",
//                       onTap: () => setModalState(() {
//                         selectedTeam = "Media & Marketing";
//                       }),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// PRIORITY
//                     const Text("Priority",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//
//                     const SizedBox(height: 10),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: buildTile(
//                             title: "High",
//                             selected: selectedPriority == "High",
//                             onTap: () => setModalState(() {
//                               selectedPriority = "High";
//                             }),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: buildTile(
//                             title: "Medium",
//                             selected: selectedPriority == "Medium",
//                             onTap: () => setModalState(() {
//                               selectedPriority = "Medium";
//                             }),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: buildTile(
//                             title: "Low",
//                             selected: selectedPriority == "Low",
//                             onTap: () => setModalState(() {
//                               selectedPriority = "Low";
//                             }),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// APPLY BUTTON
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.pop(context, {
//                             "project": selectedProject,
//                             "team": selectedTeam,
//                             "priority": selectedPriority,
//                           });
//                         },
//                         child: const Text("Apply Filters"),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//
//     /// RECEIVE RESULT
//     if (result != null) {
//       setState(() {
//         selectedProject = result["project"];
//         selectedTeam = result["team"];
//         selectedPriority = result["priority"];
//       });
//
//       debugPrint("Selected Filters: $result");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Filters Page")),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: openFilterSheet,
//           child: const Text("Open Filters"),
//         ),
//       ),
//     );
//   }
// }

//final but this is page

// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(
//     const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Filters(),
//     ),
//   );
// }
//
// class Filters extends StatefulWidget {
//   const Filters({super.key});
//
//   @override
//   State<Filters> createState() => _FiltersState();
// }
//
// class _FiltersState extends State<Filters> {
//   String? selectedProject;
//   String? selectedTeam;
//   String? selectedPriority;
//
//   void openFilterSheet() async {
//     final result = await showModalBottomSheet<Map<String, String?>>(
//       context: context,
//       backgroundColor: Colors.transparent,
//       isScrollControlled: true,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setModalState) {
//             Widget box({
//               required String title,
//               required bool isSelected,
//               required VoidCallback onTap,
//               EdgeInsets padding =
//               const EdgeInsets.symmetric(vertical: 20),
//             }) {
//               return InkWell(
//                 onTap: onTap,
//                 child: Container(
//                   padding: padding,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(15),
//                     border: Border.all(
//                       color: isSelected
//                           ? const Color.fromRGBO(79, 57, 246, 1)
//                           : const Color.fromRGBO(209, 213, 220, 1),
//                     ),
//                   ),
//                   child: Text(
//                     title,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontWeight:
//                       isSelected ? FontWeight.w600 : FontWeight.normal,
//                     ),
//                   ),
//                 ),
//               );
//             }
//
//             return Container(
//               margin: const EdgeInsets.fromLTRB(26, 26, 26, 26),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(26),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     /// HEADER (UNCHANGED DESIGN)
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: ListTile(
//                             contentPadding: EdgeInsets.zero,
//                             leading: Container(
//                               padding: const EdgeInsets.all(9),
//                               decoration: BoxDecoration(
//                                 color:
//                                 const Color.fromRGBO(224, 231, 255, 1),
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: const Icon(Icons.tune,
//                                   color: Color.fromRGBO(79, 57, 246, 1)),
//                             ),
//                             title: const Text('Filter Task'),
//                             subtitle: const Text(
//                                 'Refine your task list with advanced filters'),
//                           ),
//                         ),
//                         const Icon(Icons.cancel_outlined),
//                       ],
//                     ),
//
//                     const SizedBox(height: 26),
//
//                     /// PROJECTS (UNCHANGED LAYOUT)
//                     const Text(
//                       'Projects',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 12),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: box(
//                             title: 'ProSchools',
//                             isSelected:
//                             selectedProject == 'ProSchools',
//                             onTap: () => setModalState(() {
//                               selectedProject = 'ProSchools';
//                             }),
//                             padding: const EdgeInsets.all(30),
//                           ),
//                         ),
//                         const SizedBox(width: 7),
//                         Expanded(
//                           child: box(
//                             title: 'Marketing Campaign Q1',
//                             isSelected:
//                             selectedProject ==
//                                 'Marketing Campaign Q1',
//                             onTap: () => setModalState(() {
//                               selectedProject =
//                               'Marketing Campaign Q1';
//                             }),
//                             padding: const EdgeInsets.all(20),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 12),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: box(
//                             title: 'Mobile App Development',
//                             isSelected:
//                             selectedProject ==
//                                 'Mobile App Development',
//                             onTap: () => setModalState(() {
//                               selectedProject =
//                               'Mobile App Development';
//                             }),
//                             padding: const EdgeInsets.all(20),
//                           ),
//                         ),
//                         const SizedBox(width: 5),
//                         Expanded(
//                           child: box(
//                             title: 'Internal Tasks & Operations',
//                             isSelected:
//                             selectedProject ==
//                                 'Internal Tasks & Operations',
//                             onTap: () => setModalState(() {
//                               selectedProject =
//                               'Internal Tasks & Operations';
//                             }),
//                             padding: const EdgeInsets.all(20),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     /// TEAMS (UNCHANGED LAYOUT)
//                     const SizedBox(height: 26),
//                     const Text(
//                       'Teams',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 12),
//
//                     box(
//                       title: 'proschool.io Website team',
//                       isSelected:
//                       selectedTeam ==
//                           'proschool.io Website team',
//                       onTap: () => setModalState(() {
//                         selectedTeam =
//                         'proschool.io Website team';
//                       }),
//                       padding: const EdgeInsets.only(
//                           top: 20, bottom: 20, left: 10),
//                     ),
//
//                     const SizedBox(height: 12),
//
//                     box(
//                       title:
//                       'Media Production & Marketing Team',
//                       isSelected: selectedTeam ==
//                           'Media Production & Marketing Team',
//                       onTap: () => setModalState(() {
//                         selectedTeam =
//                         'Media Production & Marketing Team';
//                       }),
//                       padding: const EdgeInsets.all(20),
//                     ),
//
//                     /// PRIORITY (UNCHANGED LAYOUT)
//                     const SizedBox(height: 26),
//                     const Text(
//                       'Priority',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(height: 12),
//
//                     Row(
//                       children: [
//                         Expanded(
//                           child: box(
//                             title: 'High',
//                             isSelected:
//                             selectedPriority == 'High',
//                             onTap: () => setModalState(() {
//                               selectedPriority = 'High';
//                             }),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: box(
//                             title: 'Medium',
//                             isSelected:
//                             selectedPriority == 'Medium',
//                             onTap: () => setModalState(() {
//                               selectedPriority = 'Medium';
//                             }),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: box(
//                             title: 'Low',
//                             isSelected:
//                             selectedPriority == 'Low',
//                             onTap: () => setModalState(() {
//                               selectedPriority = 'Low';
//                             }),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     /// APPLY BUTTON (ADDED ONLY LOGIC, NOT DESIGN CHANGE)
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.pop(context, {
//                             "project": selectedProject,
//                             "team": selectedTeam,
//                             "priority": selectedPriority,
//                           });
//                         },
//                         child: const Text("Apply Filters"),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//
//     if (result != null) {
//       setState(() {
//         selectedProject = result["project"];
//         selectedTeam = result["team"];
//         selectedPriority = result["priority"];
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: 100,
//         backgroundColor: Colors.white,
//         title: ListTile(
//           leading: const Icon(Icons.tune,
//               color: Color.fromRGBO(79, 57, 246, 1)),
//           title: const Text('Filter Task'),
//           subtitle: const Text(
//               'Refine your task list with advanced filters'),
//           trailing: const Icon(Icons.cancel_outlined),
//         ),
//       ),
//       body: Center(
//         child: TextButton(
//           onPressed: openFilterSheet,
//           child: const Text('Press button to see UI'),
//         ),
//       ),
//     );
//   }
// }

// 3rd bottom sheet
import 'package:flutter/material.dart';

class Filters extends StatefulWidget {
  const Filters({super.key});

  @override
  State<Filters> createState() => _FiltersState();
}

class _FiltersState extends State<Filters> {
  String? selectedProject;
  String? selectedTeam;
  String? selectedPriority;

  void openSheet() async {
    final result = await showModalBottomSheet<Map<String, String?>>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Widget buildBox({
              required String title,
              required bool selected,
              required VoidCallback onTap,
              EdgeInsets padding = const EdgeInsets.all(20),
            }) {
              return InkWell(
                onTap: onTap,
                child: Container(
                  padding: padding,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: selected
                          ? const Color.fromRGBO(79, 57, 246, 1)
                          : const Color.fromRGBO(209, 213, 220, 1),
                    ),
                  ),
                  child: Text(title),
                ),
              );
            }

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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// HEADER (UNCHANGED)
                      Row(
                        children: [
                          Expanded(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: const Color.fromRGBO(224, 231, 255, 1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.tune,
                                    color: Color.fromRGBO(79, 57, 246, 1)),
                              ),
                              title: const Text('Filter Task'),
                              subtitle: const Text(
                                  'Refine your task list with advanced filters'),
                            ),
                          ),
                          const Icon(Icons.cancel_outlined),
                        ],
                      ),
                  
                      const SizedBox(height: 26),
                  
                      /// PROJECTS (UNCHANGED UI)
                      const Text('Projects',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                  
                      Row(
                        children: [
                          Expanded(
                            child: buildBox(
                              title: 'ProSchools',
                              selected: selectedProject == 'ProSchools',
                              onTap: () => setModalState(() {
                                selectedProject = 'ProSchools';
                              }),
                              padding: const EdgeInsets.all(30),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: buildBox(
                              title: 'Marketing Campaign Q1',
                              selected:
                              selectedProject == 'Marketing Campaign Q1',
                              onTap: () => setModalState(() {
                                selectedProject =
                                'Marketing Campaign Q1';
                              }),
                              padding: const EdgeInsets.all(20),
                            ),
                          ),
                        ],
                      ),
                  
                      const SizedBox(height: 12),
                  
                      Row(
                        children: [
                          Expanded(
                            child: buildBox(
                              title: 'Mobile App Development',
                              selected:
                              selectedProject == 'Mobile App Development',
                              onTap: () => setModalState(() {
                                selectedProject = 'Mobile App Development';
                              }),
                              padding: const EdgeInsets.all(20),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: buildBox(
                              title: 'Internal Tasks & Operations',
                              selected:
                              selectedProject ==
                                  'Internal Tasks & Operations',
                              onTap: () => setModalState(() {
                                selectedProject =
                                'Internal Tasks & Operations';
                              }),
                              padding: const EdgeInsets.all(20),
                            ),
                          ),
                        ],
                      ),
                  
                      const SizedBox(height: 26),
                  
                      /// TEAMS (UNCHANGED UI)
                      const Text('Teams',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                  
                      buildBox(
                        title: 'proschool.io Website team',
                        selected:
                        selectedTeam ==
                            'proschool.io Website team',
                        onTap: () => setModalState(() {
                          selectedTeam = 'proschool.io Website team';
                        }),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 10),
                      ),
                  
                      const SizedBox(height: 12),
                  
                      buildBox(
                        title:
                        'Media Production & Marketing Team',
                        selected:
                        selectedTeam ==
                            'Media Production & Marketing Team',
                        onTap: () => setModalState(() {
                          selectedTeam =
                          'Media Production & Marketing Team';
                        }),
                      ),
                  
                      const SizedBox(height: 26),
                  
                      /// PRIORITY (UNCHANGED UI)
                      const Text('Priority',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                  
                      Row(
                        children: [
                          Expanded(
                            child: buildBox(
                              title: 'High',
                              selected:
                              selectedPriority == 'High',
                              onTap: () => setModalState(() {
                                selectedPriority = 'High';
                              }),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: buildBox(
                              title: 'Medium',
                              selected:
                              selectedPriority == 'Medium',
                              onTap: () => setModalState(() {
                                selectedPriority = 'Medium';
                              }),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: buildBox(
                              title: 'Low',
                              selected:
                              selectedPriority == 'Low',
                              onTap: () => setModalState(() {
                                selectedPriority = 'Low';
                              }),
                            ),
                          ),
                        ],
                      ),
                  
                      const SizedBox(height: 20),
                  
                      /// APPLY (UNCHANGED POSITION)
                      // SizedBox(
                      //   width: double.infinity,
                      //   child: ElevatedButton(
                      //     onPressed: () {
                      //       Navigator.pop(context, {
                      //         "project": selectedProject,
                      //         "team": selectedTeam,
                      //         "priority": selectedPriority,
                      //       });
                      //     },
                      //     child: const Text("Apply Filters"),
                      //   ),
                      // ),
                      Row(
                        children: [
                          /// CLEAR ALL
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                setModalState(() {
                                  selectedProject = null;
                                  selectedTeam = null;
                                  selectedPriority = null;
                                });
                              },
                              child: const Text(
                                "Clear all filters",
                                style: TextStyle(
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          /// CANCEL
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text("Cancel"),
                            ),
                          ),

                          const SizedBox(width: 10),

                          /// APPLY
                          const SizedBox(height: 20),

                          Row(
                            children: [
                              /// CLEAR ALL (small)
                              TextButton(
                                onPressed: () {
                                  setModalState(() {
                                    selectedProject = null;
                                    selectedTeam = null;
                                    selectedPriority = null;
                                  });
                                },
                                child: const Text(
                                  "Clear all filters",
                                  style: TextStyle(color: Colors.black54),
                                ),
                              ),

                              const Spacer(),

                              /// CANCEL (medium)
                              SizedBox(
                                height: 48,
                                child: OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 20),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text("Cancel"),
                                ),
                              ),

                              const SizedBox(width: 10),

                              /// APPLY (big)
                              SizedBox(
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context, {
                                      "project": selectedProject,
                                      "team": selectedTeam,
                                      "priority": selectedPriority,
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    backgroundColor: const Color.fromRGBO(79, 57, 246, 1),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text("Apply Filters"),
                                ),
                              ),
                            ],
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
    );

    if (result != null) {
      setState(() {
        selectedProject = result["project"];
        selectedTeam = result["team"];
        selectedPriority = result["priority"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: openSheet,
          child: const Text("Open Filters"),
        ),
      ),
    );
  }
}
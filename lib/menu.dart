// import 'package:flutter/material.dart';
// import 'package:practice_app/Models/workspace_model.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// class MenuPage extends StatelessWidget {
//   final Workspace workspace;
//   const MenuPage({super.key, required this.workspace});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: Colors.white,
//         title: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text('Menu'),
//               IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 icon: Image.asset(
//                   'assets/images/cross.png',
//                   width: 20,
//                   height: 20,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Divider(color: Color.fromRGBO(229, 231, 235, 1)),
//           Container(
//             margin: EdgeInsets.all(15),
//             child: Column(
//               children: [
//                 Tasks(
//                   title: 'Tasks',
//                   icon: SvgPicture.asset(
//                     'assets/svg/tasks.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Notes',
//                   icon: SvgPicture.asset(
//                     'assets/svg/notes.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Assigned to me',
//                   icon: SvgPicture.asset(
//                     'assets/svg/assignedtome.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Reports',
//                   icon: SvgPicture.asset(
//                     'assets/svg/reports.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Free Pool',
//                   icon: SvgPicture.asset(
//                     'assets/svg/freepool.svg',
//                     width: 28,
//                     height: 28,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Members',
//                   icon: SvgPicture.asset(
//                     'assets/svg/members.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Teams',
//                   icon: SvgPicture.asset(
//                     'assets/svg/teams.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Projects',
//                   icon: SvgPicture.asset(
//                     'assets/svg/projects.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Backlogs',
//                   icon: SvgPicture.asset(
//                     'assets/svg/backlogs.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Admin Tasks',
//                   icon: SvgPicture.asset(
//                     'assets/svg/admintasks.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//                 Tasks(
//                   title: 'Profile',
//                   icon: SvgPicture.asset(
//                     'assets/svg/profile.svg',
//                     width: 24,
//                     height: 25,
//                     colorFilter: ColorFilter.mode(
//                       Color.fromRGBO(54, 65, 83, 1),
//                       BlendMode.srcIn,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           Spacer(),
//           // 🔹 Bottom Section (Profile)
//           Divider(color: Color.fromRGBO(229, 231, 235, 1)),
//
//           ListTile(
//             leading: CircleAvatar(
//               backgroundColor: Color.fromRGBO(229, 231, 235, 1),
//
//               child: SvgPicture.asset(
//                 'assets/svg/profile.svg',
//                 width: 24,
//                 height: 24,
//                 colorFilter: ColorFilter.mode(
//                   Color.fromRGBO(54, 65, 83, 1),
//                   BlendMode.srcIn,
//                 ),
//               ),
//             ),
//
//             title: Text('Mansoor Ahmad'),
//             subtitle: Text('email@gmail.com',style: TextStyle(color: Color.fromRGBO(153, 161, 175, 1),),),
//             trailing: Icon(Icons.logout,color: Color.fromRGBO(153, 161, 175, 1),),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Tasks extends StatelessWidget {
//   final String title;
//   final Widget icon;
//   const Tasks({required this.title, required this.icon, super.key});
//   @override
//   Widget build(context) {
//     return SizedBox(
//       // height: 15,
//       child: Padding(
//         padding: EdgeInsets.all(10),
//         child: Row(
//           children: [
//             SizedBox(child: icon),
//             SizedBox(width: 20),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Color.fromRGBO(54, 65, 83, 1),
//               ),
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
import 'package:practice_app/tasks.dart';
import 'package:practice_app/assignedtome.dart';
import 'package:practice_app/reports.dart';
import 'package:practice_app/notes.dart';
import 'package:practice_app/freepools.dart';
import 'package:practice_app/admintasks.dart';
import 'package:practice_app/profile.dart';
import 'package:practice_app/teams.dart';
import 'package:practice_app/members.dart';
import 'package:practice_app/projects.dart';
import 'package:practice_app/backlogs.dart';
import 'package:provider/provider.dart';
import 'package:practice_app/providers/auth_provider.dart';

class MenuPage extends StatefulWidget {

  final Workspace workspace;
  const MenuPage({super.key, required this.workspace,
  });

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Menu'),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Image.asset(
                  'assets/images/cross.png',
                  width: 20,
                  height: 20,
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            const Divider(color: Color.fromRGBO(229, 231, 235, 1)),

            // 🔥 SCROLLABLE MENU SECTION
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Container(
                  margin: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Tasks(
                        title: 'Tasks',
                        icon: SvgPicture.asset(
                          'assets/svg/tasks.svg',
                          width: 24,
                          height: 25,
                          colorFilter: const ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 0,
                        onTap: () async {
                          setState(() => selectedIndex = 0);
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  TaskScreen(workspace: widget.workspace),
                            ),
                          );
                          setState(() {});
                        },
                      ),

                      Tasks(
                        title: 'Notes',
                        icon: SvgPicture.asset(
                          'assets/svg/notes.svg',
                          width: 24,
                          height: 25,
                          colorFilter: const ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 2,
                        onTap: () async {
                          setState(() => selectedIndex = 2);
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => NotesPage()),
                          );
                          setState(() {});
                        },
                      ),
                      Tasks(
                        title: 'Assigned to me',
                        icon: SvgPicture.asset(
                          'assets/svg/assignedtome.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 3,
                        onTap: () async {
                          setState(() => selectedIndex = 3);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AssignedMe(workspace: widget.workspace),
                            ), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Reports',
                        icon: SvgPicture.asset(
                          'assets/svg/reports.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 4,
                        onTap: () async {
                          setState(() => selectedIndex = 4);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ReportsPage(),
                            ), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Free Pool',
                        icon: SvgPicture.asset(
                          'assets/svg/freepool.svg',
                          width: 28,
                          height: 28,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 5,
                        onTap: () async {
                          setState(() => selectedIndex = 5);
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FreePoolPage(),
                            ), // your page
                          );
                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Members',
                        icon: SvgPicture.asset(
                          'assets/svg/members.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 6,
                        onTap: () async {
                          setState(() => selectedIndex = 6);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MembersPage(),
                            ), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Teams',
                        icon: SvgPicture.asset(
                          'assets/svg/teams.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 7,
                        onTap: () async {
                          setState(() => selectedIndex = 7);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TeamsPage(),
                            ), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Projects',
                        icon: SvgPicture.asset(
                          'assets/svg/projects.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 8,
                        onTap: () async {
                          setState(() => selectedIndex = 8);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProjectsPage(workspace: widget.workspace),
                            ), // your page
                            // MaterialPageRoute(builder: (_) => ProjectsPage(workspace: widget.workspace)), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Backlogs',
                        icon: SvgPicture.asset(
                          'assets/svg/backlogs.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 9,
                        onTap: () async {
                          setState(() => selectedIndex = 9);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BacklogsPage(),
                            ), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Admin Tasks',
                        icon: SvgPicture.asset(
                          'assets/svg/admintasks.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 10,
                        onTap: () async {
                          setState(() => selectedIndex = 10);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AdminTasksPage(),
                            ), // your page
                          );

                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),
                      Tasks(
                        title: 'Profile',
                        icon: SvgPicture.asset(
                          'assets/svg/profile.svg',
                          width: 24,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            Color.fromRGBO(54, 65, 83, 1),
                            BlendMode.srcIn,
                          ),
                        ),
                        isSelected: selectedIndex == 11,
                        onTap: () async {
                          setState(() => selectedIndex = 11);

                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProfilePage(),
                            ), // your page
                          );
                          setState(() {}); // 👈 refresh when coming back
                        },
                      ),

                    ],
                  ),
                ),
              ),
            ),

            // 🔥 FIXED BOTTOM PROFILE SECTION
            const Divider(color: Color.fromRGBO(229, 231, 235, 1)),

            SafeArea(
              top: false,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color.fromRGBO(229, 231, 235, 1),
                  child: Text(
                    auth.firstLetter,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color.fromRGBO(54, 65, 83, 1),
                    ),
                  ),
                ),
                title: Text(auth.userName),
                subtitle:  Text(
                  auth.email,
                  style: TextStyle(color: Color.fromRGBO(153, 161, 175, 1)),
                ),
                trailing:  Icon(
                  Icons.logout,
                  color: Color.fromRGBO(153, 161, 175, 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Tasks extends StatelessWidget {
  final String title;
  final Widget icon;
  final bool isSelected;
  final VoidCallback onTap;

  const Tasks({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFFEEF2FF) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            ColorFiltered(
              colorFilter: ColorFilter.mode(
                isSelected ? Color(0xFF4F39F6) : Color.fromRGBO(54, 65, 83, 1),
                BlendMode.srcIn,
              ),
              child: icon,
            ),
            SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                color: isSelected
                    ? Color(0xFF4F39F6)
                    : Color.fromRGBO(54, 65, 83, 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

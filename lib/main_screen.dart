import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice_app/tasks.dart';
import 'package:practice_app/assignedtome.dart';
import 'package:practice_app/menu.dart';
import 'package:practice_app/projects.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:practice_app/login_page.dart';
class MainScreen extends StatefulWidget {
  final Workspace workspace;

  const MainScreen({super.key, required this.workspace});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      TaskScreen(workspace: widget.workspace),
      // LoginPage(workspace: widget.workspace,),
      AssignedMe(workspace: widget.workspace,),
      ProjectsPage(workspace: widget.workspace,),
      MenuPage(workspace: widget.workspace,
      ),
    ];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: selectedIndex == 3
          ? null
          :Container(
         decoration: BoxDecoration(
           color: Colors.white,
           border: Border(
             top: BorderSide(
               color: Colors.grey.shade300,
               width: 1,
             ),
           ),
         ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
                    type: BottomNavigationBarType.fixed,
                    currentIndex: selectedIndex,
                    selectedItemColor: const Color.fromRGBO(79, 57, 246, 1),
                    unselectedItemColor: Color.fromRGBO(74, 85, 101, 1),
                    onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
                    },
                    items:  [

            BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Tasks"),
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/images/mytask.svg', width: 25, height: 25,colorFilter: ColorFilter.mode(
              selectedIndex == 1
                  ? const Color.fromRGBO(79, 57, 246, 1)
                  : Color.fromRGBO(74, 85, 101, 1),
              BlendMode.srcIn,
            ),), label: "My Tasks",),
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/svg/projects.svg', width: 25, height: 25,colorFilter: ColorFilter.mode(
              selectedIndex == 2
                  ? const Color.fromRGBO(79, 57, 246, 1)
                  : Color.fromRGBO(74, 85, 101, 1),
              BlendMode.srcIn,
            ),), label: "Projects",),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
                    ],
                  ),
          ),
    );
  }
}

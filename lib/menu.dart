import 'package:flutter/material.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MenuPage extends StatelessWidget {
  final Workspace workspace;
  const MenuPage({super.key, required this.workspace});

  @override
  Widget build(BuildContext context) {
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

      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Divider(color: Color.fromRGBO(229, 231, 235, 1)),
          Container(
            margin: EdgeInsets.all(15),
            child: Column(
              children: [
                Tasks(
                  title: 'Tasks',
                  icon: SvgPicture.asset(
                    'assets/svg/tasks.svg',
                    width: 24,
                    height: 25,
                    colorFilter: ColorFilter.mode(
                      Color.fromRGBO(54, 65, 83, 1),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Tasks(
                  title: 'Notes',
                  icon: SvgPicture.asset(
                    'assets/svg/notes.svg',
                    width: 24,
                    height: 25,
                    colorFilter: ColorFilter.mode(
                      Color.fromRGBO(54, 65, 83, 1),
                      BlendMode.srcIn,
                    ),
                  ),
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
                ),
              ],
            ),
          ),

          Spacer(),
          // 🔹 Bottom Section (Profile)
          Divider(color: Color.fromRGBO(229, 231, 235, 1)),

          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromRGBO(229, 231, 235, 1),

              child: SvgPicture.asset(
                'assets/svg/profile.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  Color.fromRGBO(54, 65, 83, 1),
                  BlendMode.srcIn,
                ),
              ),
            ),

            title: Text('Mansoor Ahmad'),
            subtitle: Text('email@gmail.com',style: TextStyle(color: Color.fromRGBO(153, 161, 175, 1),),),
            trailing: Icon(Icons.logout,color: Color.fromRGBO(153, 161, 175, 1),),
          ),
        ],
      ),
    );
  }
}

class Tasks extends StatelessWidget {
  final String title;
  final Widget icon;
  const Tasks({required this.title, required this.icon, super.key});
  @override
  Widget build(context) {
    return SizedBox(
      // height: 15,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [
            SizedBox(child: icon),
            SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: Color.fromRGBO(54, 65, 83, 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

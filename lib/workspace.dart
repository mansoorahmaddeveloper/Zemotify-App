// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:practice_app/Models/workspace_model.dart';
// import 'package:practice_app/main_screen.dart';
//
// class Page2 extends StatefulWidget {
//   const Page2({super.key});
//
//   @override
//   State<Page2> createState() => _Page2State();
// }
//
// class _Page2State extends State<Page2> {
//   List<Workspace> workspaces = [];
//   void _showCreateWorkspaceDialog() {
//     String title = '';
//     String description = '';
//
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Create Workspace"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 decoration: InputDecoration(labelText: "Title"),
//                 onChanged: (value) => title = value,
//               ),
//               TextField(
//                 decoration: InputDecoration(labelText: "Description"),
//                 onChanged: (value) => description = value,
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   workspaces.add(
//                     Workspace(
//                       id: DateTime.now().millisecondsSinceEpoch.toString(),
//                       title: title,
//                       description: description,
//                       image: 'assets/images/proschool.png',
//                     ),
//                   );
//                 });
//
//                 Navigator.pop(context);
//               },
//               child: Text("Create"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         toolbarHeight: 60, // ✅ increase height
//         titleSpacing: 0,
//         leading: Padding(
//           padding: const EdgeInsets.only(left: 10,right: 8),
//           child: IconTheme(
//             data: const IconThemeData(color: null),
//             child: Center(
//               child: SvgPicture.asset('assets/images/zemo.svg', width: 40,height: 40,),
//             ),
//           ),
//         ),
//
//         title: const Text(
//           'Task Management',
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 12),
//             child: Center(
//               // ✅ center vertically
//               child: Icon(Icons.logout, size: 25),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: Color.fromRGBO(239, 240, 242, 1),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 13),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
//
//             const Text(
//               'Workspaces',
//               style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
//             ),
//
//             const SizedBox(height: 8),
//
//             const Text(
//               'Select a workspace to manage your tasks and team',
//               style: TextStyle(color: Color.fromRGBO(106, 114, 130, 1),fontSize: 15),
//             ),
//
//             const SizedBox(height: 15),
//
//             SizedBox(
//               height: 50,
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _showCreateWorkspaceDialog,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Color.fromRGBO(79, 57, 246, 1),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                 ),
//                 child: const Text(
//                   '+ Create Workspace',
//                   style: TextStyle(color: Colors.white, fontSize: 18),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 15),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: workspaces.length,
//                 itemBuilder: (context, index) {
//                   final ws = workspaces[index];
//
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 15),
//                     child: WorkspaceCard(
//                       title: ws.title,
//                       description: ws.description,
//                       image: ws.image,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => MainScreen(workspace: ws),
//                           ),
//                         );
//                       },
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class WorkspaceCard extends StatelessWidget {
//   final String title;
//   final String description;
//   final String image;
//   final VoidCallback? onTap;
//   const WorkspaceCard({
//     super.key,
//     required this.title,
//     required this.description,
//     required this.image,
//     required this.onTap,
//   });
//   @override
//   Widget build(context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Padding(
//         padding: EdgeInsets.only(top:5,left:5,right: 5),
//         child: Container(
//           width: double.infinity,
//           height: 163,
//           decoration: BoxDecoration(
//             color: Color.fromRGBO(246, 246, 246, 1),
//             borderRadius: BorderRadius.circular(15),
//             border: Border.all(color: Color.fromRGBO(229, 231, 235, 1))
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(17),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Image(image: AssetImage(image), width: 48, height: 48),
//                     Image(
//                       image: AssetImage('assets/images/arrow.png'),
//                       width: 24,
//                       height: 24,
//                     ),
//                   ],
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 17.0, top: 8, bottom: 5),
//                 child: Text(
//                   title,
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 17, ),
//                 child: Text(
//                   description,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w300,
//                     color: Color.fromRGBO(106, 114, 130, 1),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:practice_app/main_screen.dart';
import 'package:practice_app/services/workspace_service.dart';
import 'package:practice_app/login_page.dart';
class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  bool isLoading = true;
  Future<void> fetchWorkspaces() async {
    try {
      final data = await WorkspaceService.getWorkspaces();

      setState(() {
        workspaces = data.map((e) => Workspace.fromJson(e)).toList();
        isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() => isLoading = false);
    }
  }
  @override
  void initState() {
    super.initState();
    fetchWorkspaces();
  }
  List<Workspace> workspaces = [];
  void _showCreateWorkspaceDialog() {
    String title = '';
    String description = '';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Create Workspace"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(labelText: "Title"),
                onChanged: (value) => title = value,
              ),
              TextField(
                decoration: InputDecoration(labelText: "Description"),
                onChanged: (value) => description = value,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                final success = await WorkspaceService.createWorkspace(
                  title,
                  description,
                );

                if (success) {
                  Navigator.pop(context);
                  fetchWorkspaces(); // 🔥 reload from API
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Failed to create workspace")),
                  );
                }
              },
              child: Text("Create"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 60, // ✅ increase height
        titleSpacing: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10,right: 8),
          child: IconTheme(
            data: const IconThemeData(color: null),
            child: Center(
              child: SvgPicture.asset('assets/images/zemo.svg', width: 40,height: 40,),
            ),
          ),
        ),

        title: const Text(
          'Task Management',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        // actions: [
        //   Padding(
        //     padding: const EdgeInsets.only(right: 12),
        //     child: Center(
        //       // ✅ center vertically
        //       child: Icon(Icons.logout, size: 25),
        //     ),
        //   ),
        // ],
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, size: 25),
            onPressed: () async {


              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
                    (route) => false, // removes all previous screens
              );
            },
          ),
        ],
      ),
      backgroundColor: Color.fromRGBO(239, 240, 242, 1),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            const Text(
              'Workspaces',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              'Select a workspace to manage your tasks and team',
              style: TextStyle(color: Color.fromRGBO(106, 114, 130, 1),fontSize: 15),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showCreateWorkspaceDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(79, 57, 246, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  '+ Create Workspace',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 15),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : workspaces.isEmpty
                  ? const Center(child: Text("No Workspaces Found"))
                  : ListView.builder(
                itemCount: workspaces.length,
                itemBuilder: (context, index) {
                  final ws = workspaces[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: WorkspaceCard(
                      title: ws.name,
                      description: ws.description,
                      image: 'assets/images/proschool.png',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MainScreen(workspace: ws),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WorkspaceCard extends StatelessWidget {
  final String title;
  final String description;
  final String image;
  final VoidCallback? onTap;
  const WorkspaceCard({
    super.key,
    required this.title,
    required this.description,
    required this.image,
    required this.onTap,
  });
  @override
  Widget build(context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(top:5,left:5,right: 5),
        child: Container(
          width: double.infinity,
          height: 163,
          decoration: BoxDecoration(
              color: Color.fromRGBO(246, 246, 246, 1),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Color.fromRGBO(229, 231, 235, 1))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(17),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image(image: AssetImage(image), width: 48, height: 48),
                    Image(
                      image: AssetImage('assets/images/arrow.png'),
                      width: 24,
                      height: 24,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 17.0, top: 8, bottom: 5),
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 17, ),
                child: Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    color: Color.fromRGBO(106, 114, 130, 1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


import 'package:practice_app/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:practice_app/services/auth_service.dart';
import 'package:practice_app/Widgets/task_listview.dart';
import 'package:practice_app/Widgets/task_boardview.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice_app/services/task_service.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AssignedMe extends StatefulWidget {
  final Workspace workspace;

  const AssignedMe({super.key, required this.workspace});

  @override
  State<AssignedMe> createState() => _AssignedMeState();
}

class _AssignedMeState extends State<AssignedMe> {
  List tasks = [];
  List filteredTasks = [];

  Future<void> fetchTasks() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString("access");
    final userId = prefs.getInt("userId"); // 👈 IMPORTANT
    final workspaceId = widget.workspace.id;

    final url =
        "https://zemoworks.com/api/tasks/?workspace=$workspaceId&assignee=$userId";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      tasks = List<Map<String, dynamic>>.from(data);

      filteredTasks = tasks;

      setState(() {});
    } else {
      print("ERROR FETCHING TASKS");
      tasks = [];
      filteredTasks = [];
      setState(() {});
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
    return filteredTasks.where((task) {
      final apiStatus = (task["status"] ?? "")
          .toString()
          .replaceAll("_", " ")
          .toUpperCase();

      return apiStatus == status.toUpperCase();
    }).toList();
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
              'Assigned to Me',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Manage and track all your tasks'),
          ),

          // Add Task Button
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
                      ],
                    ),
                  ),
                ),

                /// Filter Button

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
                padding: EdgeInsets.only(top: 5),
                // margin: EdgeInsets.ON(5),
                decoration: BoxDecoration(
                  color: Color(0XFFF9FAFB),
                  border: Border(top: BorderSide(color: Color(0XFFE5E7EB)),),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: statuses.map((status) {
                    final tasksByStatus = getTasksByStatus(status);
                    return statusColumn(
                      title: status,
                      count: tasksByStatus.length,
                      tasks: tasksByStatus.map((task) {
                        return taskCard(
                            title: task["title"] ?? "",
                            priority: task["priority"] ?? "",
                            status: task["status"] ?? "PENDING",

                            task_project: task["task_project"] != null
                        ? task["task_project"]["name"]
                            : "",
                            team: "teamName",
                            user: (task["assignees"] is List &&
                            task["assignees"].isNotEmpty)
                            ? (() {
                          final member = task["assignees"].firstWhere(
                                (user) =>
                            (user["role"] ?? "")
                                .toString()
                                .toLowerCase() ==
                                "member",
                            orElse: () => null,
                          );

                          if (member != null &&
                              member["first_name"] != null &&
                              member["first_name"]
                                  .toString()
                                  .isNotEmpty) {
                            return member["first_name"][0]
                                .toUpperCase();
                          }

                          return "A";
                        })()
                            : "A",

                        start_date:
                        task["start_date"].toString().split("T")[0],

                        due_date:
                        task["due_date"].toString().split("T")[0],

                        hours_spent:
                        task["hours_spent"]?.toString() ?? "0:00",

                        // userName: (task["assignees"] != null &&
                        // task["assignees"].isNotEmpty)
                        // ? task["assignees"]
                        //     .where((user) =>
                        // user["role"] == "MEMBER")
                        //     .map<String>((user) =>
                        // "${user["first_name"] ?? ""} ${user["last_name"] ?? ""}"
                        //     .trim())
                        //     .join(", ")
                        //     : "Unknown User",
                          onStatusChange: (newStatus) {
                            setState(() {
                              task["status"] = newStatus; // 🔥 MOVE TASK
                              applyFilters();             // 🔥 UPDATE UI
                            });
                          },
                        );
                      }).toList(),
                    );
                  }).toList(),
                ),
              ),
                  )
                : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                color: const Color(0XFFF9FAFB),
                width: 1200, // or your total table width
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// 🔥 FIXED HEADER
                    headerRow(),
                    /// 🔥 SCROLLABLE BODY
                    Expanded(
                      child: ListView(
                        children: filteredTasks.map((task) {
                          return taskRow(
                            title: task["title"] ?? "",

                            task_project:
                            task["task_project"] != null
                                ? task["task_project"]["name"]
                                : "", // TEMP mapping
                            team:
                            (task["assignees"] != null &&
                                task["assignees"].isNotEmpty)
                                ? task["assignees"]
                                .map((u) => u["username"])
                                .toList()
                                .join(", ")
                                : "", // until API provides it

                            priority: task["priority"] ?? "",
                            status: task["status"] ?? "PENDING",

                            start_date:
                            task["start_date"].toString().split(
                              "T",
                            )[0] ??
                                "",
                            due_date:
                            task["due_date"].toString().split(
                              "T",
                            )[0] ??
                                "",

                            hours_spent:
                            task["hours_spent"]?.toString() ??
                                "0:00",

                              user: (task["assignees"] is List &&
                              task["assignees"].isNotEmpty)
                              ? (() {
                            final member = task["assignees"].firstWhere(
                                  (user) =>
                              (user["role"] ?? "").toString().toLowerCase() == "member",
                              orElse: () => null,
                            );

                            if (member != null &&
                                member["first_name"] != null &&
                                member["first_name"].toString().isNotEmpty) {
                              return member["first_name"][0].toUpperCase();
                            }

                            return "A";
                          })()
                              : "A",
                              userName: (task["assignees"] != null &&
                              task["assignees"].isNotEmpty)
                              ? task["assignees"]
                              .where((user) => user["role"] == "MEMBER")
                              .map<String>((user) =>
                              "${user["first_name"] ?? ""} ${user["last_name"] ?? ""}".trim())
                              .join(", ")
                              : "Unknown User",
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            )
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

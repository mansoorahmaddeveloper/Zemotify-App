import 'package:flutter/material.dart';
import 'package:practice_app/create_task.dart';
import 'package:practice_app/Widgets/task_listview.dart';
import 'package:practice_app/Widgets/task_boardview.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice_app/services/task_service.dart';
import 'package:practice_app/core/roles/permissions.dart';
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
  List<dynamic> projects = [];
  List<dynamic> teams = [];
  int? userId;
  String userRole = "";
  Future<void> loadRole() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      userRole = prefs.getString("role") ?? "";
      userId = prefs.getInt("userId");
    });
  }

  final TextEditingController searchController = TextEditingController();
  bool canEditTask(Map task) {
    final assignees = task["assignees"] ?? [];

    if (userId == null) return false;

    return assignees.any((u) => u["id"] == userId);
  }

  String searchQuery = "";
  List tasks = [];
  List filteredTasks = [];
  Future<void> fetchFilterData() async {
    final workspaceId = widget.workspace.id;

    final fetchedProjects = await TaskService.getProjects(workspaceId);

    final fetchedTeams = await TaskService.getTaskLists(workspaceId);

    setState(() {
      projects = fetchedProjects;
      teams = fetchedTeams;
    });
  }

  Future<void> fetchTasks() async {
    try {
      final workspaceId = widget.workspace.id;

      final data = await TaskService.getTasks(workspaceId);
      final taskLists = await TaskService.getTaskLists(workspaceId);
      final formattedTasks = await Future.wait(
        data.map((task) async {
          final matchedTeam = taskLists.firstWhere(
            (team) => team["id"] == task["task_list"],
            orElse: () => {},
          );

          final teamName = matchedTeam["name"] ?? "";

          return {
            "title": task["title"] ?? "",
            "priority": task["priority"] ?? "",
            "status": task["status"] ?? "PENDING",

            "task_project": task["task_project"] != null
                ? task["task_project"]["name"]
                : "",

            "team": teamName,

            "user": (task["assignees"] is List && task["assignees"].isNotEmpty)
                ? (() {
                    final member = task["assignees"].firstWhere(
                      (user) =>
                          (user["role"] ?? "").toString().toLowerCase() ==
                          "member",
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

            "start_date": task["start_date"].toString().split("T")[0],

            "due_date": task["due_date"].toString().split("T")[0],

            "hours_spent": task["hours_spent"]?.toString() ?? "0:00",

            "userName":
                (task["assignees"] != null && task["assignees"].isNotEmpty)
                ? task["assignees"]
                      .where((user) => user["role"] == "MEMBER")
                      .map<String>(
                        (user) =>
                            "${user["first_name"] ?? ""} ${user["last_name"] ?? ""}"
                                .trim(),
                      )
                      .join(", ")
                : "Unknown User",
          };
        }).toList(),
      );

      setState(() {
        tasks = formattedTasks;
        filteredTasks = formattedTasks;
      });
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
    fetchFilterData();
    loadRole();
  }

  String? selectedProject;
  String? selectedTeam;
  String? selectedPriority;
  String? selectedStatus;

  int getFilterCount() {
    int count = 0;

    if (selectedProject != null) count++;
    if (selectedTeam != null) count++;
    if (selectedPriority != null) count++;
    if (selectedStatus != null) count++;
    return count;
  }

  void applyFilters() {
    searchTasks(searchQuery);
  }


  void searchTasks(String query) {
    searchQuery = query.toLowerCase();

    setState(() {
      filteredTasks = tasks.where((task) {
        /// 🔍 SEARCH

        final matchesSearch =
            (task["title"] ?? "").toString().toLowerCase().contains(
              searchQuery,
            ) ||
            (task["team"] ?? "").toString().toLowerCase().contains(
              searchQuery,
            ) ||
            (task["userName"] ?? "").toString().toLowerCase().contains(
              searchQuery,
            ) ||
            (task["priority"] ?? "").toString().toLowerCase().contains(
              searchQuery,
            ) ||
            (task["status"] ?? "").toString().toLowerCase().contains(
              searchQuery,
            );

        ///  PROJECT FILTER

        final projectMatch =
            selectedProject == null ||
            task["task_project"].toString().toLowerCase() ==
                selectedProject!.toLowerCase();

        ///  TEAM FILTER

        final teamMatch =
            selectedTeam == null ||
            task["team"].toString().toLowerCase() ==
                selectedTeam!.toLowerCase();

        ///  PRIORITY FILTER

        final priorityMatch =
            selectedPriority == null ||
            task["priority"].toString().toLowerCase() ==
                selectedPriority!.toLowerCase();

        ///  STATUS FILTER

        final statusMatch =
            selectedStatus == null ||
            task["status"].toString().replaceAll("_", " ").toLowerCase() ==
                selectedStatus!.toLowerCase();

        return matchesSearch &&
            projectMatch &&
            teamMatch &&
            priorityMatch &&
            statusMatch;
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
                  MaterialPageRoute(builder: (context) =>  CreateTask(
                    workspace: widget.workspace,
                    projects: projects, // These are already fetched in fetchFilterData()
                    teams: teams,
                  )
                  ),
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
                    controller: searchController,

                    onChanged: (value) {
                      searchTasks(value);
                    },

                    decoration: InputDecoration(
                      hintText: 'Search Tasks..',

                      hintStyle: TextStyle(
                        color: Color.fromRGBO(10, 10, 10, 0.5),
                        fontSize: 22,
                      ),

                      border: InputBorder.none,

                      suffixIcon: searchQuery.isNotEmpty
                          ? IconButton(
                              icon: Icon(Icons.close),
                              onPressed: () {
                                searchController.clear();
                                searchTasks("");
                              },
                            )
                          : null,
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
                        // const SizedBox(width: 12),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),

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

                              child: Column(
                                children: [
                                  // 🔥 FIXED HEADER
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Colors.grey.shade200,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: ListTile(
                                            contentPadding: EdgeInsets.zero,
                                            leading: Container(
                                              padding: const EdgeInsets.all(9),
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
                                          icon: Image.asset(
                                            'assets/images/cross.png',
                                            width: 20,
                                            height: 20,
                                          ),
                                          onPressed: () =>
                                              Navigator.pop(context),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // 🔥 SCROLLABLE BODY (ONLY THIS SCROLLS)
                                  Expanded(
                                    child: SingleChildScrollView(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // PROJECTS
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
                                                  Wrap(
                                                    spacing: 10,
                                                    runSpacing: 10,
                                                    children: projects.map((
                                                      project,
                                                    ) {
                                                      final projectName =
                                                          project["name"] ?? "";

                                                      return GestureDetector(
                                                        onTap: () {
                                                          setState(() {
                                                            selectedProject =
                                                                projectName;
                                                          });
                                                        },

                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 14,
                                                                vertical: 10,
                                                              ),

                                                          decoration: BoxDecoration(
                                                            color:
                                                                selectedProject ==
                                                                    projectName
                                                                ? const Color(
                                                                    0XFFEEF2FF,
                                                                  )
                                                                : Colors.white,

                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),

                                                            border: Border.all(
                                                              color:
                                                                  selectedProject ==
                                                                      projectName
                                                                  ? const Color(
                                                                      0XFF4F39F6,
                                                                    )
                                                                  : Colors
                                                                        .grey
                                                                        .shade300,
                                                            ),
                                                          ),

                                                          child: Text(
                                                            projectName,
                                                            style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color:
                                                                  selectedProject ==
                                                                      projectName
                                                                  ? const Color(
                                                                      0XFF4F39F6,
                                                                    )
                                                                  : Colors
                                                                        .black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }).toList(),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 20),

                                          // TEAMS
                                          const Text(
                                            'Teams',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 12),

                                          Wrap(
                                            spacing: 10,
                                            runSpacing: 10,
                                            children: teams.map((team) {
                                              final teamName =
                                                  team["name"] ?? "";

                                              return GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    selectedTeam = teamName;
                                                  });
                                                },

                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 14,
                                                        vertical: 10,
                                                      ),

                                                  decoration: BoxDecoration(
                                                    color:
                                                        selectedTeam == teamName
                                                        ? const Color(
                                                            0XFFEEF2FF,
                                                          )
                                                        : Colors.white,

                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),

                                                    border: Border.all(
                                                      color:
                                                          selectedTeam ==
                                                              teamName
                                                          ? const Color(
                                                              0XFF4F39F6,
                                                            )
                                                          : Colors
                                                                .grey
                                                                .shade300,
                                                    ),
                                                  ),

                                                  child: Text(
                                                    teamName,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color:
                                                          selectedTeam ==
                                                              teamName
                                                          ? const Color(
                                                              0XFF4F39F6,
                                                            )
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                          ),

                                          const SizedBox(height: 20),

                                          // PRIORITY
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
                                                      selectedPriority ==
                                                      'High',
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
                                                      selectedPriority ==
                                                      'Medium',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedPriority =
                                                          'Medium';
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
                                          SizedBox(height: 12),
                                          const Text(
                                            'Status',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'PENDING',
                                                  selected:
                                                      selectedStatus ==
                                                      'PENDING',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus =
                                                          'PENDING';
                                                    });
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'IN PROGRESS',
                                                  selected:
                                                      selectedStatus ==
                                                      'IN PROGRESS',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus =
                                                          'IN PROGRESS';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'HOLD',
                                                  selected:
                                                      selectedStatus == 'HOLD',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus = 'HOLD';
                                                    });
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'READY FOR QA',
                                                  selected:
                                                      selectedStatus ==
                                                      'READY FOR QA',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus =
                                                          'READY FOR QA';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'QA',
                                                  selected:
                                                      selectedStatus == 'QA',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus = 'QA';
                                                    });
                                                  },
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'CLIENT REVIEW',
                                                  selected:
                                                      selectedStatus ==
                                                      'CLIENT REVIEW',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus =
                                                          'CLIENT REVIEW';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 12),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _buildSelectableBox(
                                                  label: 'DONE',
                                                  selected:
                                                      selectedStatus == 'DONE',
                                                  onTap: () {
                                                    setState(() {
                                                      selectedStatus = 'DONE';
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // 🔥 FIXED BOTTOM BAR
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 22,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                          color: Colors.grey.shade200,
                                        ),
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                      color: Color(0XFFF9FAFB),
                                    ),
                                    child: Row(
                                      children: [
                                        // CLEAR ALL
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              selectedProject = null;
                                              selectedTeam = null;
                                              selectedPriority = null;
                                              selectedStatus = null;
                                            });
                                            applyFilters();
                                          },
                                          child: const Text(
                                            "Clear all \n filters",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),

                                        const Spacer(),

                                        // CANCEL
                                        Container(
                                          height: 90,
                                          width: 110,
                                          margin: const EdgeInsets.only(
                                            right: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                            ),
                                          ),
                                          child: InkWell(
                                            onTap: () => Navigator.pop(context),
                                            child: const Center(
                                              child: Text("Cancel"),
                                            ),
                                          ),
                                        ),

                                        // APPLY
                                        Container(
                                          height: 90,
                                          width: 120,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            color: Color(0XFF4F39F6),
                                          ),
                                          child: InkWell(
                                            onTap: () {
                                              Navigator.pop(context, {
                                                "project": selectedProject,
                                                "team": selectedTeam,
                                                "priority": selectedPriority,
                                                "status": selectedStatus,
                                              });
                                              applyFilters();
                                            },
                                            child: Center(
                                              child: Text(
                                                "Apply \nFilters(${getFilterCount()})",
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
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
                          selectedStatus = result["status"];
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
                              color: Color.fromRGBO(79, 57, 246, 1),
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
                      selectedStatus = null;
                    });
                    searchTasks(""); // 🔥 THIS IS THE FIX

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
                      padding: EdgeInsets.only(top: 5),
                      // margin: EdgeInsets.ON(5),
                      decoration: BoxDecoration(
                        color: Color(0XFFF9FAFB),
                        border: Border(
                          top: BorderSide(color: Color(0XFFE5E7EB)),
                        ),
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
                                task_project: task["task_project"],
                                team: task["team"] ?? "AA",
                                priority: task["priority"] ?? "",
                                hours_spent: task["hours_spent"] ?? "0:00",
                                user: task["user"] ?? "A",
                                start_date: task["start_date"] ?? "",
                                due_date: task["due_date"] ?? "",
                                status: task["status"] ?? "",
                                onStatusChange: (newStatus) {
                                  setState(() {
                                    task["status"] = newStatus; // 🔥 MOVE TASK
                                    applyFilters(); // 🔥 UPDATE UI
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
                      padding: EdgeInsets.only(top: 14, left: 14),
                      decoration: BoxDecoration(
                        color: Color(0XFFF9FAFB),
                        border: Border(
                          top: BorderSide(color: Color(0XFFE5E7EB)),
                        ),
                      ),
                      child: Container(
                        color: const Color(0XFFF9FAFB),
                        width: 1300, // or your total table width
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
                                    title: task["title"],
                                    task_project: task["task_project"],
                                    team: task["team"],
                                    priority: task["priority"],
                                    status: task["status"],
                                    start_date: task["start_date"],
                                    due_date: task["due_date"],
                                    hours_spent: task["hours_spent"] ?? "0:00",
                                    user: task["user"] ?? "A",
                                    userName: task["userName"] ?? "User",
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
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
        ),
      ),
    ),
  );
}

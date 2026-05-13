import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice_app/Models/workspace_model.dart';


class TeamMember {
  final String name;
  final String? image; // null if no image
  TeamMember({required this.name, this.image});
}
class ProjectsPage extends StatefulWidget {
  final Workspace workspace;
  const ProjectsPage({super.key, required this.workspace});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  int totalProjects = 0;
  int activeProjects = 0;
  int completedProjects = 0;
  int totalTasksCount = 0;
  DateTime? selectedDate;
  final TextEditingController startdateController = TextEditingController();
  final TextEditingController enddateController = TextEditingController();
  @override
  List<ProjectModel> projects = [];

  bool isLoading = true;
  Future<void> fetchProjects() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final access = prefs.getString("access");
      final workspaceId = widget.workspace.id;

      final url = "https://zemoworks.com/api/project-lists/?workspace=$workspaceId";

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Authorization": "Bearer $access",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode != 200) {
        throw Exception("Failed to load projects");
      }

      final List data = jsonDecode(response.body);

      // Fetch all project tasks in parallel for much better performance
      final List<ProjectModel> loadedProjects = await Future.wait(data.map((project) async {
        final projectId = project["id"];

        // Using 'project' as query param to filter tasks by project
        // Note: If this still returns same data, the API might expect 'project_id' or 'task_project'
        final taskUrl = "https://zemoworks.com/api/tasks/?workspace=$workspaceId&project=$projectId";
        final taskResponse = await http.get(
          Uri.parse(taskUrl),
          headers: {
            "Authorization": "Bearer $access",
            "Content-Type": "application/json",
          },
        );

        final List taskData = (taskResponse.statusCode == 200) ? jsonDecode(taskResponse.body) : [];

        // CALCULATIONS
        int totalTasks = taskData.length;
        int completedTasks = taskData.where((t) => t["status"] == "DONE").length;
        double progress = totalTasks == 0 ? 0 : completedTasks / totalTasks;

        // TEAM
        final List<TeamMember> projectTeam = [];
        final Set<int> uniqueUsers = {};
        for (var t in taskData) {
          final assignees = t["assignees"];
          if (assignees is List) {
            for (var user in assignees) {
              final id = user["id"];
              if (id != null && uniqueUsers.add(id)) {
                projectTeam.add(TeamMember(
                  name: user["username"] ?? "User",
                  image: user["profile_image"],
                ));
              }
            }
          }
        }

        // DATES
        DateTime? startDate;
        DateTime? dueDate;
        for (var t in taskData) {
          final start = t["start_date"];
          final due = t["due_date"];

          if (start != null) {
            final d = DateTime.tryParse(start);
            if (d != null) {
              startDate = (startDate == null || d.isBefore(startDate)) ? d : startDate;
            }
          }

          if (due != null) {
            final d = DateTime.tryParse(due);
            if (d != null) {
              dueDate = (dueDate == null || d.isAfter(dueDate)) ? d : dueDate;
            }
          }
        }

        return ProjectModel(
          title: project["name"] ?? "No Title",
          description: project["description"] ?? "Project from API",
          status: (totalTasks > 0 && completedTasks == totalTasks) ? "Completed" : "Active",
          priority: project["priority"] ?? "Medium Priority",
          progress: progress,
          completedTasks: completedTasks,
          totalTasks: totalTasks,
          startDate: startDate ?? DateTime.now(),
          dueDate: dueDate ?? DateTime.now(),
          team: projectTeam,
        );
      }).toList());

      setState(() {
        projects = loadedProjects;
        isLoading = false;

        totalProjects = projects.length;
        activeProjects = projects.where((p) => p.status == "Active").length;
        completedProjects = projects.where((p) => p.status == "Completed").length;
        totalTasksCount = projects.fold(0, (sum, p) => sum + p.totalTasks);
      });
    } catch (e) {
      print("Error fetching projects: $e");
      setState(() {
        isLoading = false;
      });
    }
  }


  void showCreateProjectBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.92,
          minChildSize: 0.6,
          maxChildSize: 0.95,
          builder: (_, controller) {
            return Container(
              margin: const EdgeInsets.fromLTRB(20, 7, 20, 50),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24),bottom:Radius.circular(24) ),
              ),
              child: Column(
                children: [

                  // ================= HEADER =================
                  Padding(
                    padding: const EdgeInsets.only(left: 16,bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 50,
                            height: 5,
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Color(0XFFE5E7EB),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const Text(
                          "Create New Project",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "Fill in the details to create a new project",
                          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: Color(0XFFE5E7EB),),
                  // ================= SCROLLABLE FORM =================
                  Expanded(
                    child: SingleChildScrollView(
                      controller: controller,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [

                          _buildField("Project Name *", hint: "Enter project name"),
                          const SizedBox(height: 12),

                          _buildField(
                            "Description",
                            hint: "Enter project description",
                            maxLines: 3,
                          ),
                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(child: _buildField("Status",)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildField("Priority", )),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(
                                child: _buildField(
                                  "Start Date",
                                  controller: startdateController,
                                  readOnly: true, // prevents keyboard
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
                              ),
                                const SizedBox(width: 12),
                              Expanded(
                                child: _buildField(
                                  "End Date",
                                  controller: enddateController,
                                  readOnly: true, // prevents keyboard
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
                                ),
                              )
                            ],
                          ),

                          const SizedBox(height: 12),

                          _buildField("Team Members", maxLines: 4),

                          const SizedBox(height: 8),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Hold Ctrl/Cmd to select multiple members",
                              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),

                  // ================= FIXED BUTTON =================
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        top: BorderSide(color: Color(0XFFE5E7EB)),
                      ),
                        borderRadius: BorderRadius.only(bottomLeft:Radius.circular(20),bottomRight: Radius.circular(20)),
                    ),

                    child:Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.all(15),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11),
                                side: BorderSide(color: Color(0xFFD1D5DC)),
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              'Cancel',
                              style: TextStyle(color: Color(0XFF364153),fontSize: 16),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextButton(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.all(15),
                              backgroundColor: Color(0xFF4F39F6),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11),
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              'Create Project',
                              style: TextStyle(color: Colors.white,fontSize: 16),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildField(
      String label, {
        String? hint,
        int maxLines = 1,
        TextEditingController? controller,
        VoidCallback? onTap,
        bool readOnly = false,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 15),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0XFF364153),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint, // can be null now
            hintStyle: const TextStyle(
              color: Color(0XFFD1D5DC),
              fontSize: 16,
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0XFFD1D5DC)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0XFF4F39F6)),
            ),
          ),
        ),
      ],
    );
  }
  @override
  void initState() {
    super.initState();
    fetchProjects();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 35,top: 35,right: 35),
          // padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ================= HEADER =================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Projects",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Manage and track all \nyour projects",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  // Create Button
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 36, vertical: 14),
                    decoration: BoxDecoration(
                      color: Color(0XFF4F39F6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:  Row(
                      children: [
                        Icon(Icons.add, color: Colors.white, size: 18),
                        SizedBox(width: 8),
                        TextButton(
                          onPressed: (){
                            showCreateProjectBottomSheet(context);
                          },
                          child:Text("Create\nProject",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        )
                      ],
                    ),
                  )
                ],
              ),

              const SizedBox(height: 25),

              // ================= STATS LIST =================
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      // ===== STATS CONTAINER =====
                      Column(
                        children: [
                          ProjectStatCard(
                            title: "Total Projects",
                            value: totalProjects.toString(),

                            icon: SvgPicture.asset(
                              'assets/svg/projects.svg',
                              width: 18,
                              height: 18,
                              fit: BoxFit.scaleDown,
                              colorFilter: ColorFilter.mode(Color(0xFF6A5AE0), BlendMode.srcIn),
                            ),
                            color: Color(0xFF6A5AE0),
                            bgColor: Color(0xFFE9E6FF),
                          ),
                          ProjectStatCard(
                            title: "Active",
                            value: activeProjects.toString(),

                            icon: Icon(Icons.access_time,color: Colors.green,),
                            color: Colors.green,
                            bgColor: Color(0xFFE7F9EE),
                          ),
                          ProjectStatCard(
                            title: "Completed",
                            value: completedProjects.toString(),
                            icon: SvgPicture.asset(
                              'assets/svg/projects.svg',
                              width: 24,
                              height: 25,
                              fit: BoxFit.scaleDown,
                              colorFilter: ColorFilter.mode(Color(0XFF155DFC), BlendMode.srcIn),
                            ),
                            color: Colors.blue,
                            bgColor: Color(0xFFE7F0FF),
                          ),
                          ProjectStatCard(
                            title: "Total Tasks",
                            value: totalTasksCount.toString(),                            icon: SizedBox(
                              width: 12,
                              height: 12,
                              child: SvgPicture.asset(
                                'assets/svg/members.svg',
                                colorFilter: ColorFilter.mode(Color(0xFF9810FA), BlendMode.srcIn),
                                fit: BoxFit.scaleDown,
                              ),
                            ),
                            color: Color(0xFF7C4DFF),
                            bgColor: Color(0xFFF1E9FF),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ===== PROJECT LIST CONTAINER =====
                      isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: projects.length,
                              itemBuilder: (context, index) {
                                return ProjectCard(
                                  key: ValueKey(projects[index].title +
                                      projects[index].startDate.toString()),
                                  project: projects[index],
                                );
                              },
                            )

                    ],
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
class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ================= TOP =================
          Row(
            children: [
              Container(
                height: 44,
                width: 33,
                decoration: BoxDecoration(
                  color: Color(0XFF615FFF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child:  SvgPicture.asset('assets/svg/projects.svg',fit: BoxFit.scaleDown,
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      project.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0XFF6A7282),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ================= STATUS + PRIORITY =================
          Row(
            children: [
              _badge(project.status, Color(0XFFDCFCE7), Color(0XFF008236)),
              const SizedBox(width: 8),
              _badge(project.priority,
                  Color(0XFFFFE2E2), Color(0XFFC10007)),
            ],
          ),

          const SizedBox(height: 14),

          // ================= PROGRESS =================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Progress",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
              Text("${(project.progress * 100).toInt()}%"),
            ],
          ),
          const SizedBox(height: 6),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: project.progress,
              minHeight: 6,
              backgroundColor: Color(0XFFE5E7EB),
              color: Color(0XFF615FFF),
            ),
          ),

          const SizedBox(height: 6),
          Text(
            "${project.completedTasks} of ${project.totalTasks} tasks completed",
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),

          const SizedBox(height: 14),

          // ================= DATES =================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _dateItem("Start Date", project.startDate),
              _dateItem("Due Date", project.dueDate),
            ],
          ),

          const Divider(height: 24,color: Color(0XFFF3F4F6),),

          // ================= TEAM + ACTIONS =================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              // TEAM
              Row(
                children: [
                  SvgPicture.asset('assets/svg/members.svg',
                    fit: BoxFit.scaleDown,
                    colorFilter: ColorFilter.mode(Color(0xFF99A1AF), BlendMode.srcIn),
                  ),
                  const SizedBox(width: 6),
                  const Text("Team:", style: TextStyle(fontSize: 16,color: Color(0XFF6A7282))),
                  const SizedBox(width: 8),

                  SizedBox(
                    height: 30,
                    width: (project.team.length > 3 ? 4 : project.team.length) * 23,
                    child: Stack(
                      children: [
                        for (int i = 0; i < project.team.take(3).length; i++)
                          Positioned(
                            left: i * 20, // 👈 controls overlap
                            child: _avatar(project.team[i]),
                          ),

                        if (project.team.length > 3)
                          Positioned(
                            left: 3 * 21,
                            child: _moreAvatar(project.team.length - 3),
                          ),
                      ],
                    ),
                  )
                ],
              ),

              // ACTIONS
              Row(
                children:  [
                  SvgPicture.asset('assets/svg/edit.svg'),
                  SizedBox(width: 12),
                  SvgPicture.asset('assets/svg/delete.svg'),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  // ================= BADGE =================
  Widget _badge(String text, Color bg, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, color: color),
      ),
    );
  }

  // ================= DATE =================
  Widget _dateItem(String title, DateTime date) {
    return Row(
      children: [
        const Icon(Icons.calendar_today, size: 14, color: Color(0XFF99A1AF)),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 12,color: Color(0XFF6A7282))),
            Text(
              "${date.month}/${date.day}/${date.year}",
              style: const TextStyle(fontSize: 12),
            ),
          ],
        )
      ],
    );
  }

  // ================= AVATAR =================
  Widget _avatar(TeamMember user) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: ClipOval(
        child: user.image != null
            ? Image.network(
          user.image!,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallbackAvatar(user),
        )
            : _fallbackAvatar(user),
      ),
    );
  }
  Widget _fallbackAvatar(TeamMember user) {
    return Container(
      color: const Color(0XFFE0E7FF),
      child: Center(
        child: Text(
          user.name.isNotEmpty ? user.name[0].toUpperCase() : "U",
          style: const TextStyle(
            fontSize: 12,
            color: Color(0XFF4F39F6),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
  Widget _moreAvatar(int count) {
    return Container(
      height: 30,
      width: 30,
      decoration:  BoxDecoration(
        color: Color(0XFFF3F4F6),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white,width: 2),
      ),
      child: Center(
        child: Text(
          "+$count",
          style: const TextStyle(fontSize: 12, color: Color(0XFF4A5565)),
        ),
      ),
    );
  }
}
class ProjectStatCard extends StatelessWidget {
  final String title;
  final String value;
  final Widget icon;
  final Color color;
  final Color bgColor;

  const ProjectStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 23),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Color(0XFFE5E7EB)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          // LEFT SIDE TEXT
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // RIGHT ICON BOX
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: icon,
          ),
        ],
      ),
    );
  }
}
class ProjectModel {
  final String title;
  final String description;
  final String status; // Active / Completed
  final String priority; // High / Medium / Low
  final double progress; // 0.0 → 1.0
  final int completedTasks;
  final int totalTasks;
  final DateTime startDate;
  final DateTime dueDate;
  final List<TeamMember> team;
  ProjectModel({
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.progress,
    required this.completedTasks,
    required this.totalTasks,
    required this.startDate,
    required this.dueDate,
    required this.team,
  });

}
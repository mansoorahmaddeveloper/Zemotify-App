import 'package:flutter/material.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:practice_app/data/task_data.dart';
import 'package:practice_app/tasks.dart';
import 'package:practice_app/create_task.dart';
import '../data/project_data.dart';
import '../Models/project_model.dart';
import '../data/task_data.dart';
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
  int totalTasks = 0;
  List<Project> visibleProjects = [];
  void filterProjects() {
    visibleProjects = projects.where((project) {
      return project.workspaceId == widget.workspace.id;
    }).toList();
  }
  Widget _projectCard(Project project) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// TITLE
          Text(
            project.name,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 5),

          /// DESCRIPTION
          // Text(
          //   project.description ?? "",
          //   style: TextStyle(color: Colors.grey),
          // ),

          SizedBox(height: 10),

          /// STATUS ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                project.status,
                style: TextStyle(
                  color: project.status == "ACTIVE"
                      ? Colors.green
                      : Colors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Text(
                "View Tasks",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _statCard(String title, int count) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color.fromRGBO(243, 244, 246, 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
  @override
  void initState() {
    super.initState();
    filterProjects();
    calculateStats();
  }
  void calculateStats() {
    totalProjects = visibleProjects.length;

    activeProjects = visibleProjects
        .where((p) => p.status == "ACTIVE")
        .length;

    completedProjects = visibleProjects
        .where((p) => p.status == "COMPLETED")
        .length;

    totalTasks = tasks
        .where((t) => t["workspaceId"] == widget.workspace.id)
        .length;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Projects",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "Manage your workspace projects",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),

      body: Column(
        children: [

          /// 🔹 STATS CARDS
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                _statCard("Total", totalProjects),
                _statCard("Active", activeProjects),
                _statCard("Completed", completedProjects),
                _statCard("Tasks", totalTasks),
              ],
            ),
          ),

          /// 🔹 PROJECT LIST
          Expanded(
            child: visibleProjects.isEmpty
                ? Center(child: Text("No Projects Found"))
                : ListView.builder(
              itemCount: visibleProjects.length,
              itemBuilder: (context, index) {
                final project = visibleProjects[index];

                return _projectCard(project);
              },
            ),
          ),
        ],
      ),
    );
  }
}
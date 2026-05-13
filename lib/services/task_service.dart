import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TaskService {
  static const baseUrl = "https://zemoworks.com/api";

  // GET TASKS BY WORKSPACE
  static Future<List<dynamic>> getTasks(int workspaceId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    final response = await http.get(
      Uri.parse("$baseUrl/tasks/?workspace_id=$workspaceId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    print("TASK STATUS: ${response.statusCode}");
    print("TASK BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load tasks");
    }
  }
  static Future<List<dynamic>> getAssignedTasks(int workspaceId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");
    final userId = prefs.getInt("userId");

    final response = await http.get(
      Uri.parse("$baseUrl/tasks/?workspace=$workspaceId&assignee=$userId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    print("ASSIGNED STATUS: ${response.statusCode}");
    print("ASSIGNED BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load assigned tasks");
    }
  }


  static Future<List<dynamic>> getTaskLists(int workspaceId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    final response = await http.get(
      Uri.parse("$baseUrl/task-lists/?workspace=$workspaceId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }
  static Future<bool> updateTaskStatus({
    required int taskId,
    required String status,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    final response = await http.patch(
      Uri.parse("$baseUrl/tasks/$taskId/"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "status": status,
      }),
    );

    print("UPDATE STATUS: ${response.statusCode}");
    print("UPDATE BODY: ${response.body}");

    return response.statusCode == 200;
  }
  // CREATE TASK
  // static Future<bool> createTask({
  //   required int workspaceId,
  //   required String title,
  //   required String description,
  //   required String priority,
  //   required String status,
  //   required List<int> assignees,
  // }) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final token = prefs.getString("access");
  //
  //   final response = await http.post(
  //     Uri.parse("$baseUrl/tasks/"),
  //     headers: {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer $token",
  //     },
  //     body: jsonEncode({
  //       "task_list": workspaceId,
  //       "title": title,
  //       "description": description,
  //       "priority": priority,
  //       "status": status,
  //       "assignee_ids": assignees,
  //     }),
  //   );
  //
  //   print("CREATE STATUS: ${response.statusCode}");
  //   print("CREATE BODY: ${response.body}");
  //
  //   return response.statusCode == 201;
  // }
  static Future<bool> createTask({
    required int workspaceId,
    required String title,
    required String description,
    required String priority,
    required String status,
    required int taskListId,
    required int projectId,
    required String startDate,
    required String dueDate,
    required String hoursSpent,
    required List<int> assignees,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    // Same query parameter as used in display API
    final response = await http.post(
      Uri.parse("$baseUrl/tasks/?workspace_id=$workspaceId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "title": title,
        "description": description,
        "priority": priority,
        "status": status,
        "task_list": taskListId,
        "task_project": projectId,
        "start_date": startDate,
        "due_date": dueDate,
        "hours_spent": hoursSpent,
        "assignee_ids": assignees,
      }),
    );

    return response.statusCode == 201;
  }
  static Future<List<dynamic>> getProjects(int workspaceId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    final response = await http.get(
      Uri.parse("$baseUrl/project-lists/?workspace=$workspaceId"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }
}

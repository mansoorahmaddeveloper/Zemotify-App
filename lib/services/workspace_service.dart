import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class WorkspaceService {
  static const baseUrl = "https://zemoworks.com/api";

  // GET WORKSPACES
  static Future<List<dynamic>> getWorkspaces() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    final response = await http.get(
      Uri.parse("$baseUrl/workspaces/"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load workspaces");
    }
  }

  // CREATE WORKSPACE
  static Future<bool> createWorkspace(String name, String description) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("access");

    final response = await http.post(
      Uri.parse("$baseUrl/workspaces/"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "name": name,
        "description": description,
      }),
    );

    return response.statusCode == 201;
  }
}
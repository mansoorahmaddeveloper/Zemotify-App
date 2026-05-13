import 'package:practice_app/core/roles/app_roles.dart';
class Permissions {

  /// TASKS
  static bool canCreateTask(String role) {
    return [
      AppRoles.superAdmin,
      AppRoles.workspaceAdmin,
      AppRoles.teamLead,
    ].contains(role);
  }

  static bool canUpdateTask(String role) {
    return [
      AppRoles.superAdmin,
      AppRoles.workspaceAdmin,
      AppRoles.teamLead,
      AppRoles.teamMember,
    ].contains(role);
  }

  static bool canDeleteTask(String role) {
    return [
      AppRoles.superAdmin,
      AppRoles.workspaceAdmin,
    ].contains(role);
  }

  /// WORKSPACE
  static bool canManageWorkspace(String role) {
    return [
      AppRoles.superAdmin,
      AppRoles.workspaceAdmin,
    ].contains(role);
  }

  /// USERS
  static bool canManageUsers(String role) {
    return [
      AppRoles.superAdmin,
      AppRoles.workspaceAdmin,
    ].contains(role);
  }

  /// PROJECTS
  static bool canCreateProject(String role) {
    return [
      AppRoles.superAdmin,
      AppRoles.workspaceAdmin,
    ].contains(role);
  }

  /// ROLE MANAGEMENT
  static bool canAssignRoles(String role) {
    return role == AppRoles.superAdmin;
  }
}
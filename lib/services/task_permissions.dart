class TaskPermissions {
  static bool canEditTask({
    required int? userId,
    required List assignees,
  }) {
    if (userId == null) return false;

    return assignees.any((u) => u["id"] == userId);
  }
}
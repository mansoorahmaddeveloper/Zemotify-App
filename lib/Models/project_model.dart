class Project {
  final int id;
  final String name;
  final int workspaceId;
  final String status; // ACTIVE or COMPLETED

  Project({
    required this.id,
    required this.name,
    required this.workspaceId,
    required this.status,
  });
}
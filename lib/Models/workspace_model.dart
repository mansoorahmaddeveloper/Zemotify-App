// class Workspace {
//   final String id;
//   final String title;
//   final String description;
//   final String image;
//
//   Workspace({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.image,
//   });
// }
class Workspace {
  final int id;
  final String name;
  final String description;

  Workspace({
    required this.id,
    required this.name,
    required this.description,
  });

  factory Workspace.fromJson(Map<String, dynamic> json) {
    return Workspace(
      id: json["id"],
      name: json["name"],
      description: json["description"] ?? "",
    );
  }
}
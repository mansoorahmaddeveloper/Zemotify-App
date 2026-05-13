import 'package:flutter/material.dart';
class RoleManager {
  static String currentRole = "";

  static void setRole(String role) {
    currentRole = role;
  }

  static String get role => currentRole;
}
class RoleGuard extends StatelessWidget {
  final bool allowed;
  final Widget child;

  const RoleGuard({
    super.key,
    required this.allowed,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!allowed) return SizedBox.shrink();
    return child;
  }
}
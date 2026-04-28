import 'package:flutter/material.dart';
class FreePoolPage extends StatefulWidget {
  const FreePoolPage({super.key});

  @override
  State<FreePoolPage> createState() => _FreePoolPageState();
}

class _FreePoolPageState extends State<FreePoolPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Free Pool')),
      body: const Center(child: Text('Free Pool Page')),
    );
  }
}
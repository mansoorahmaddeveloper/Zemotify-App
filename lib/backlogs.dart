import 'package:flutter/material.dart';

class BacklogsPage extends StatefulWidget {
  const BacklogsPage({super.key});

  @override
  State<BacklogsPage> createState() => _BacklogsPageState();
}

class _BacklogsPageState extends State<BacklogsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backlogs')),
      body: const Center(child: Text('Backlogs Page')),
    );
  }
}
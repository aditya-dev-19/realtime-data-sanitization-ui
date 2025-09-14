import 'package:flutter/material.dart';

class ThreatDetectionScreen extends StatelessWidget {
  const ThreatDetectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Threat Detection")),
      body: const Center(
        child: Text("Threat Detection Page"),
      ),
    );
  }
}

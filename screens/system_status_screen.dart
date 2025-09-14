import 'package:flutter/material.dart';

class SystemStatusScreen extends StatelessWidget {
  const SystemStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final models = [
      {"name": "Analyzed dynamic behavior", "status": "Normal Load", "accuracy": "98.2%", "color": Colors.green},
      {"name": "Analyzed network traffic", "status": "Normal Load", "accuracy": "97.5%", "color": Colors.green},
      {"name": "Analyzed text", "status": "High Load", "accuracy": "95.3%", "color": Colors.orange},
      {"name": "Analyzed file", "status": "Normal Load", "accuracy": "99.1%", "color": Colors.green},
      {"name": "Detected phishing", "status": "Normal Load", "accuracy": "96.8%", "color": Colors.green},
      {"name": "Detected code injection", "status": "Normal Load", "accuracy": "97.9%", "color": Colors.green},
      {"name": "Analyzed system calls", "status": "Normal Load", "accuracy": "98.7%", "color": Colors.green},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1A2F),
        elevation: 0,
        title: const Text(
          "System Status",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {},
              icon: const Icon(Icons.refresh, size: 18), // ✅ replaced Lucide with Material
              label: const Text("Refresh"),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Health Card
            const Text(
              "Service Health",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF162A45),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: const [
                  Icon(Icons.check_circle, color: Colors.green, size: 40),
                  SizedBox(height: 10),
                  Text(
                    "All Systems Operational",
                    style: TextStyle(color: Colors.green, fontSize: 16, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Model Information
            const Text(
              "Model Information",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: models.length,
                itemBuilder: (context, index) {
                  final model = models[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F344F),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left side: name + accuracy
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              model["name"] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Accuracy: ${model["accuracy"]}",
                              style: const TextStyle(color: Colors.grey, fontSize: 13),
                            ),
                          ],
                        ),

                        // Right side: status with dot
                        Row(
                          children: [
                            Icon(Icons.circle, size: 12, color: model["color"] as Color),
                            const SizedBox(width: 6),
                            Text(
                              model["status"] as String,
                              style: TextStyle(
                                color: model["color"] as Color,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

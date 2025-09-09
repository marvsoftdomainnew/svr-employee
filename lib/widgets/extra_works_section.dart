// ✅ Extra Work Section
import 'package:flutter/material.dart';

class ExtraWorkSection extends StatefulWidget {
  const ExtraWorkSection({super.key});

  @override
  State<ExtraWorkSection> createState() => ExtraWorkSectionState();
}

class ExtraWorkSectionState extends State<ExtraWorkSection> {
  final TextEditingController _controller = TextEditingController();
  static final List<String> extraWorks = [];

  void _addWork() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        extraWorks.add(_controller.text.trim());
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Extra Work",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  hintText: "Enter extra work",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _addWork,
              child: const Text("Add"),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (extraWorks.isNotEmpty)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: extraWorks.map((w) => Text("• $w")).toList(),
            ),
          ),
      ],
    );
  }
}

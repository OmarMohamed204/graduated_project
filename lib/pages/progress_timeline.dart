import 'package:flutter/material.dart';

class ProgressTimeline extends StatelessWidget {
  const ProgressTimeline({super.key});

  final List<Map<String, String>> steps = const [
    {'title': 'Submitted', 'day': 'Day 1'},
    {'title': 'Under Review', 'day': 'Day 1'},
    {'title': 'Assigned to Cleaning Team', 'day': 'Day 2'},
    {'title': 'In Progress', 'day': 'Day 3'},
    {'title': 'Resolved', 'day': 'Day 4'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: const Text(
            'Progress',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF858095),
            ),
          ),
        ),

        const SizedBox(height: 10),

        // White Card
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
          
            child: Column(
              children: steps.map((step) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
          
                  child: Row(
                    children: [
                      // Green Dot
                      Container(
                        width: 14,
                        height: 14,
                        decoration: const BoxDecoration(
                          color: Color(0xFF269D66),
                          shape: BoxShape.circle,
                        ),
                      ),
          
                      const SizedBox(width: 14),
          
                      // Step Title
                      Expanded(
                        child: Text(
                          step['title']!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
          
                      // Day
                      Text(
                        step['day']!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF999999),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

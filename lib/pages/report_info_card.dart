
import 'package:flutter/material.dart';

class ReportInfoCard extends StatelessWidget {
  const ReportInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
      
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            // Title and Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
      
                const Text(
                  'Garbage',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
      
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F5E9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Resolved',
                    style: TextStyle(
                      color: Color(0xFF319B65),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
      
            const SizedBox(height: 8),
      
            // Description
            const Text(
              'Large pile of garbage next to the school for 3 days.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
      
            const SizedBox(height: 8),
      
            // Confirmations
            const Text(
              '27 people confirmed this problem',
              style: TextStyle(
                color: Color(0xFF7545C5),
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

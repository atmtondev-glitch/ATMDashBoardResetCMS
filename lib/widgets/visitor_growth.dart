import 'package:flutter/material.dart';

class VisitorGrowth extends StatelessWidget {
  const VisitorGrowth({super.key});

  @override
  Widget build(BuildContext context) {
     final visitorClasses = [
      {'name': 'Class A', 'count': '15,045', 'color': Colors.blue},
      {'name': 'Class B', 'count': '9,105', 'color': Colors.red},
      {'name': 'Class C', 'count': '17,225', 'color': Colors.purpleAccent},
    ];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Visitor growth',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          ...visitorClasses.map((vc) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: vc['color'] as Color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(vc['name'] as String),
                  const Spacer(),
                  Text(
                    vc['count'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text(' Users'),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

class TopStats extends StatelessWidget {
  const TopStats({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      {
        'title': 'Total Revenue',
        'value': '\$62,839',
        'change': '+16%',
        'icon': Icons.attach_money,
        'color': Colors.blue,
      },
      {
        'title': 'Total Transactions',
        'value': '67,902',
        'change': '+16%',
        'icon': Icons.swap_horiz,
        'color': Colors.blue,
      },
      {
        'title': 'Total Customers',
        'value': '43,456',
        'change': '+0.4%',
        'icon': Icons.people,
        'color': Colors.blue,
      },
    ];
    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      stat['title'] as String,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                    ),
                    Icon(stat['icon'] as IconData?, color: stat['color'] as Color),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  stat['value'] as String,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Last 24 hours • ${stat['change']}',
                  style: TextStyle(
                    color: (stat['change'] as String).contains('+')
                        ? Colors.lightBlue
                        : Colors.red,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

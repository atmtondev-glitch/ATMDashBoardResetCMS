import 'package:flutter/material.dart';

class CountryStats extends StatelessWidget {
  const CountryStats({super.key});

  final List<String> countries = const [
    'LUANGPRABANG',
    'VIENTIANE', 
    'PAKSE',
  ];

  @override
  Widget build(BuildContext context) {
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
            'Country',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          ...countries.map((country) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(country),
                  const Spacer(),
                  const Icon(Icons.trending_up, size: 23, color: Colors.blue),const SizedBox(width: 8),
                  const Text(' 23%'),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
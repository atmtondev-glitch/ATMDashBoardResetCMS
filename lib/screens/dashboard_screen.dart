import 'package:dashboard_web_app/widgets/country_stats.dart';
import 'package:dashboard_web_app/widgets/latest_orders_table.dart';
import 'package:dashboard_web_app/widgets/revenue_chart.dart';
import 'package:dashboard_web_app/widgets/sidebar.dart';
import 'package:dashboard_web_app/widgets/top_stats.dart';
import 'package:dashboard_web_app/widgets/visitor_growth.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Sidebar(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
          
          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dashboard',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      // Dark mode toggle button
                      IconButton(
                        onPressed: () {
                          // Toggle theme
                        },
                        icon: const Icon(Icons.dark_mode),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Top Stats Cards
                  const TopStats(),
                  const SizedBox(height: 24),
                  
                  // First Row: Country + Map + Sales Overview
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: const CountryStats(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 3,
                        child: Container(
                          height: 180,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: Text('Map View - United Kingdom'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sales overview',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              const Text('3.7K Products', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Second Row: Visitor Growth + Revenue Chart
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: const VisitorGrowth(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 3,
                        child: const RevenueChart(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Latest Orders Table
                  const LatestOrdersTable(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

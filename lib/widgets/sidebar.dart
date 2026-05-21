import 'package:dashboard_web_app/screens/user_list_screen.dart';
import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final List<Map<String, dynamic>> menuItems = const [
    {'icon': Icons.dashboard, 'title': 'Upload documents'},
    {'icon': Icons.shopping_bag, 'title': 'Check user cms', 'route': '/checkusercms'},
    {'icon': Icons.people, 'title': 'ATM Id Verification Form'},
    {'icon': Icons.receipt, 'title': 'Visa exchange rate'},
    // {'icon': Icons.bar_chart, 'title': 'Statistics'},
    // {'icon': Icons.campaign, 'title': 'Campaigns'},
    // {'icon': Icons.history, 'title': 'Log Activities'},
    // {'icon': Icons.settings, 'title': 'Settings'},
    // {'icon': Icons.help, 'title': 'Help'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(right: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Column(
        children: [
          // Logo
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                // ປ່ຽນຈາກ Container ເປັນ Image.asset
                Image.asset(
                  'assets/images/logo150.png',
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,filterQuality: FilterQuality.high,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ATM Dev',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'LDB.thavadsay@gmail.com',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(),

          // Menu Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final isSelected = selectedIndex == index;
                final item = menuItems[index];
                return ListTile(
                  leading: Icon(menuItems[index]['icon']),
                  title: Text(menuItems[index]['title']),
                  selected: isSelected,
                  selectedTileColor: Theme.of(
                    context,
                  ).colorScheme.primary.withOpacity(0.1),
                  onTap: () {
                    onItemSelected(index);
                    final route = item['route'] as String;
                    _navigateToRoute(context, route);
                  },
                );
              },
            ),
          ),

          const Divider(),

          // Dark Mode Toggle at bottom
          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text('Dark Mode'),
            trailing: Switch(
              value: Theme.of(context).brightness == Brightness.dark,
              onChanged: (value) {
                // Toggle theme
              },
            ),
          ),
        ],
      ),
    );
  }
  //////
  ///
   void _navigateToRoute(BuildContext context, String route) {
    switch (route) {
      case '/checkusercms':
        // ສຳລັບ Upload documents - ສາມາດປ່ຽນເປັນໜ້າຂອງທ່ານ
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const UserListScreen(), // ປ່ຽນເປັນ UploadScreen ຖ້າມີ
          ),
        );
        break;
      case '/users':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const UserListScreen(),
          ),
        );
        break;
      case '/atm':
        // TODO: ເພີ່ມໜ້າ ATM Id Verification Form
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ATM Id Verification Form - Coming soon!')),
        );
        break;
      case '/visa':
        // TODO: ເພີ່ມໜ້າ Visa exchange rate
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Visa exchange rate - Coming soon!')),
        );
        break;
      default:
        break;
    }
  }
}


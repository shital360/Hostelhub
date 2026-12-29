import 'package:material_ui/material_ui.dart';

import 'fees_screen.dart';
import 'mess_menu_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

const _green = Color(0xFF13703E);
const _lightGreen = Color(0xFFE8F4EC);
const _background = Color(0xFFF4FBF6);

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.userName = 'carolin'});

  final String userName;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedTab = 0;

  // Replace these with real navigation when the other screens are ready.
  void _open(String page) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$page coming soon')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: _selectedTab == 1
            ? MessMenuScreen(onBack: () => setState(() => _selectedTab = 0))
            : _selectedTab == 2
            ? NotificationsScreen(onBack: () => setState(() => _selectedTab = 0))
            : _selectedTab == 3
            ? ProfileScreen(onBack: () => setState(() => _selectedTab = 0))
            : SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, ${widget.userName} 👋',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Welcome back to your hostel!!',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              _roomCard(),
              const SizedBox(height: 28),
              _quickActions(),
              const SizedBox(height: 24),
              _sectionHeader("Today's Mess Menu", () => setState(() => _selectedTab = 1)),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _MealItem('Breakfast', '(eggs,toast)', 'assets/images/breakfast.jpg'),
                  _MealItem('Lunch', '(dal,rice)', 'assets/images/dal bhat.jpg'),
                  _MealItem('Dinner', '(Veg,thali)', 'assets/images/dinner.jpg'),
                ],
              ),
              const SizedBox(height: 24),
              _sectionHeader('Recent Notices', () => setState(() => _selectedTab = 2)),
              const SizedBox(height: 8),
              _noticeCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _roomCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _green,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black87),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Icon(Icons.hotel, size: 38, color: _green),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Room 204 - Block B',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Room Details',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () => _open('Room details'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                  ),
                  child: const Text('View Details'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickActions() {
    const actions = [
      (Icons.restaurant, 'mess'),
      (Icons.account_balance_wallet, 'Fees'),
      (Icons.report_problem_outlined, 'Complaints'),
      (Icons.build, 'maintenance'),
    ];

    return Row(
      children: [
        for (final (icon, label) in actions)
          Expanded(
            child: InkWell(
              onTap: () {
                if (label == 'mess') {
                  setState(() => _selectedTab = 1);
                } else if (label == 'Fees') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FeesScreen()),
                  );
                } else {
                  _open(label);
                }
              },
              borderRadius: BorderRadius.circular(12),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _lightGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, size: 30, color: _green),
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _sectionHeader(String title, VoidCallback onViewAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: onViewAll,
          style: TextButton.styleFrom(foregroundColor: _green),
          child: const Text(
            'View All',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _noticeCard() {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Colors.black87),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _selectedTab = 2),
        child: const Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: _lightGreen,
                child: Icon(Icons.restaurant, color: _green),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mess Menu Change', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Tomorrow lunch will be special\n(Chicken Curry)\nOct 5,2026'),
                  ],
                ),
              ),
              Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomBar() {
    return NavigationBar(
      selectedIndex: _selectedTab,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFBFE3D5),
      onDestinationSelected: (index) => setState(() => _selectedTab = index),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home, color: _green), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.restaurant, color: _green), label: 'Mess'),
        NavigationDestination(icon: Icon(Icons.notifications, color: _green), label: 'Notices'),
        NavigationDestination(icon: Icon(Icons.person, color: _green), label: 'Profile'),
      ],
    );
  }
}

class _MealItem extends StatelessWidget {
  const _MealItem(this.title, this.items, this.imagePath);

  final String title;
  final String items;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 80,
              height: 64,
              fit: BoxFit.cover,
              // Shows an icon until you add the photo.
              errorBuilder: (context, error, stackTrace) => Container(
                width: 80,
                height: 64,
                color: _lightGreen,
                child: const Icon(Icons.fastfood, color: _green),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          Text(items, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

import 'app_style.dart';
import 'room_details_screen.dart';

const _menu = [
  (Icons.person_outline, 'Personal Information'),
  (Icons.person_outline, 'Room Details'),
  (Icons.account_balance_wallet, 'Payment History'),
  (Icons.report_problem_outlined, 'Complaints'),
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        PageHeader(title: 'My Profile', onBack: onBack),
        const SizedBox(height: 16),
        const Center(child: Avatar('assets/images/carolin.png', size: 110)),
        const SizedBox(height: 20),
        const Text(
          'Carolin Gurung',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kGreen),
        ),
        const SizedBox(height: 24),
        for (final (icon, title) in _menu)
          AppTile(
            leading: Icon(icon, color: kGreen),
            title: title,
            onTap: () {
              if (title == 'Room Details') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RoomDetailsScreen()),
                );
              } else {
                comingSoon(context, title);
              }
            },
          ),
        const SizedBox(height: 24),
        FilledButton(
          // Later: navigate to your login screen here.
          onPressed: () => comingSoon(context, 'Logout'),
          style: FilledButton.styleFrom(
            backgroundColor: kGreen,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: const Text('Logout'),
        ),
      ],
    );
  }
}

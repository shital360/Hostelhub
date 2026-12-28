import 'package:flutter/material.dart';

import 'app_style.dart';

// Dummy data: (icon, title, date, type)
const _items = [
  (Icons.event_note, 'Mess Menu Change', 'Oct 1, 2025 • 10:30 AM', 'Updates'),
  (Icons.currency_rupee, 'Hostel Fee Reminder', 'Oct 1, 2025 • 9:15 AM', 'Updates'),
  (Icons.wifi, 'WiFi Maintenance', 'Oct 1, 2025 • 08:45 PM', 'Updates'),
  (Icons.assignment_outlined, 'New Notice: Library Hours', 'Sep 30, 2025 • 11:50 AM', 'Notices'),
];

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final visible = _items.where((item) => _filter == 'All' || item.$4 == _filter);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        PageHeader(title: 'Notifications', onBack: widget.onBack),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final name in ['All', 'Notices', 'Updates'])
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilledButton(
                    onPressed: () => setState(() => _filter = name),
                    style: FilledButton.styleFrom(
                      backgroundColor: _filter == name ? kGreen : kLightGreen,
                      foregroundColor: _filter == name ? Colors.white : kGreen,
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
                    ),
                    child: Text(name),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 20),
        for (final (icon, title, date, type) in visible)
          AppTile(
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: type == 'Updates' ? const Color(0xFFFFF0E5) : kLightGreen,
              child: Icon(icon, color: type == 'Updates' ? Colors.deepOrange : kGreen),
            ),
            title: title,
            subtitle: date,
            onTap: () => comingSoon(context, title),
          ),
      ],
    );
  }
}
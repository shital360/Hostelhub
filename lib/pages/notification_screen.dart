import 'package:material_ui/material_ui.dart';

const _green = Color(0xFF13703E);
const _lightGreen = Color(0xFFE8F4EC);
const _lightOrange = Color(0xFFFFF0E5);
const _titleColor = Color(0xFF0B3B36);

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
        Row(
          children: [
            IconButton(onPressed: widget.onBack, icon: const Icon(Icons.arrow_back)),
            const SizedBox(width: 4),
            const Text(
              'Notifications',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _titleColor),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final name in ['All', 'Notices', 'Updates'])
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: FilledButton(
                    onPressed: () => setState(() => _filter = name),
                    style: FilledButton.styleFrom(
                      backgroundColor: _filter == name ? _green : _lightGreen,
                      foregroundColor: _filter == name ? Colors.white : _green,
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
          Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Colors.black87),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: type == 'Updates' ? _lightOrange : _lightGreen,
                child: Icon(icon, color: type == 'Updates' ? Colors.deepOrange : _green),
              ),
              title: Text(
                title,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold, color: _titleColor),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(date),
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
      ],
    );
  }
}
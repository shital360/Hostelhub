import 'package:material_ui/material_ui.dart';

import '../theme/app_style.dart';

// Dummy data
const _members = [
  ('Carolin Gurung', 'Roll No 24', 'assets/images/carolin.png'),
  ('Sujina Karki', 'Roll No 23', 'assets/images/sujina.png'),
];

const _facilities = [
  (Icons.wifi, 'WiFi'),
  (Icons.door_sliding, 'Wardrobe'),
  (Icons.lightbulb_outline, 'Light'),
  (Icons.water_drop_outlined, 'Water'),
];

class RoomDetailsScreen extends StatelessWidget {
  const RoomDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            PageHeader(title: 'Room Details', onBack: () => Navigator.pop(context)),
            const SizedBox(height: 8),
            Image.asset(
              'assets/images/room.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: kLightGreen,
                child: const Icon(Icons.bed, size: 64, color: kGreen),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Room 204 - Block B\n3 bed . Shared Room',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
            ),
            const Divider(color: Colors.black87),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Room Members',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  for (final (name, roll, photo) in _members)
                    AppTile(
                      leading: Avatar(photo),
                      title: name,
                      subtitle: roll,
                      onTap: () => comingSoon(context, name),
                    ),
                  const Text(
                    'Recent Facilities',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kGreen),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (final (icon, label) in _facilities)
                        Tooltip(
                          message: label,
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(icon, size: 34, color: kGreen),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () => comingSoon(context, 'Report Issue'),
                    style: FilledButton.styleFrom(
                      backgroundColor: kGreen,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Report Issue'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
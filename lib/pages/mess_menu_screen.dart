import 'package:material_ui/material_ui.dart';

const _green = Color(0xFF13703E);
const _lightGreen = Color(0xFFE8F4EC);

// Dummy data: (meal, time, items, image)
const _today = [
  ('Breakfast', '(7:00 AM - 9:00 AM)', 'Eggs, Toast, Tea', 'assets/images/breakfast.jpg'),
  ('Lunch', '(12:00 PM - 2:00 PM)', 'Rice, Dal, Chicken Curry', 'assets/images/dal bhat.jpg'),
  ('Dinner', '(7:00 PM - 9:00 PM)', 'Roti, Sabji, Dal', 'assets/images/dinner.jpg'),
];

const _tomorrow = [
  ('Breakfast', '(7:00 AM - 9:00 AM)', 'Paratha, Curd, Tea', 'assets/images/breakfast.jpg'),
  ('Lunch', '(12:00 PM - 2:00 PM)', 'Rice, Dal, Tarkari', 'assets/images/dal bhat.jpg'),
  ('Dinner', '(7:00 PM - 9:00 PM)', 'Rice, Paneer, Salad', 'assets/images/dinner.jpg'),
];

class MessMenuScreen extends StatefulWidget {
  const MessMenuScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<MessMenuScreen> createState() => _MessMenuScreenState();
}

class _MessMenuScreenState extends State<MessMenuScreen> {
  bool _showToday = true;

  Widget _dayButton(String label, bool isToday) {
    final selected = _showToday == isToday;
    return Expanded(
      child: OutlinedButton(
        onPressed: () => setState(() => _showToday = isToday),
        style: OutlinedButton.styleFrom(
          backgroundColor: selected ? _green : Colors.white,
          foregroundColor: selected ? Colors.white : Colors.black87,
          padding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label,
            textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            IconButton(onPressed: widget.onBack, icon: const Icon(Icons.arrow_back)),
            const Expanded(
              child: Text(
                'Mess Menu',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _dayButton('Today\nOct 5', true),
            const SizedBox(width: 24),
            _dayButton('Tomorrow\nOct 6', false),
          ],
        ),
        const SizedBox(height: 24),
        for (final (meal, time, items, image) in _showToday ? _today : _tomorrow)
          Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.black87),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(meal,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold, color: _green)),
                      const SizedBox(height: 8),
                      ClipOval(
                        child: Image.asset(
                          image,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const CircleAvatar(
                            radius: 32,
                            backgroundColor: _lightGreen,
                            child: Icon(Icons.restaurant, color: _green),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(time, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text(items, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
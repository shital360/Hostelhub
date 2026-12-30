import 'package:hostel_hub/pages/login_screen.dart';
import 'package:material_ui/material_ui.dart';

const _green = Color(0xFF13703E);
const _lightGreen = Color(0xFFE8F4EC);

const _menu = [
  (Icons.person_outline, 'Personal Information'),
  (Icons.person_outline, 'Room Details'),
  (Icons.account_balance_wallet, 'Payment History'),
  (Icons.report_problem_outlined, 'Complaints'),
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  void _comingSoon(BuildContext context, String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$name coming soon')));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back)),
            const Expanded(
              child: Text(
                'My Profile',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
        const SizedBox(height: 16),
        Center(
          child: ClipOval(
            child: Image.asset(
              'assets/images/avatar.png',
              width: 110,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                debugPrint('IMAGE ERROR: $error');
                return const CircleAvatar(
                  radius: 55,
                  backgroundColor: _lightGreen,
                  child: Icon(Icons.person, size: 64, color: _green),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Carolin Gurung',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: _green,
          ),
        ),
        const SizedBox(height: 24),
        for (final (icon, title) in _menu)
          Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 14),
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.black87),
            ),
            child: ListTile(
              onTap: () => _comingSoon(context, title),
              leading: Icon(icon, color: _green),
              title: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: _green,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Logout'),
        ),
      ],
    );
  }
}
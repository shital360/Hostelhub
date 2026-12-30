import 'package:material_ui/material_ui.dart';

const _green = Color(0xFF13703E);
const _background = Color(0xFFF4FBF6);

// Dummy data: (name, amount, due date)
const _fees = [
  ('Hostel Fee', 'Rs. 8,500', 'Oct 10, 2026'),
  ('Mess Fee', 'Rs. 4,000', 'Oct 15, 2026'),
];
const _total = 'Rs. 12,500';

class FeesScreen extends StatefulWidget {
  const FeesScreen({super.key});

  @override
  State<FeesScreen> createState() => _FeesScreenState();
}

class _FeesScreenState extends State<FeesScreen> {
  String _method = 'eSewa';

  void _comingSoon(String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$name coming soon')));
  }

  Widget _card(Widget child, VoidCallback onTap) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Colors.black87),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(12), child: child),
      ),
    );
  }

  Widget _methodCard(String title, String subtitle, Widget leading) {
    final selected = _method == title;
    return _card(
      Row(
        children: [
          leading,
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle),
              ],
            ),
          ),
          Icon(
            selected ? Icons.check_circle : Icons.chevron_right,
            color: selected ? _green : Colors.black87,
          ),
        ],
      ),
      () => setState(() => _method = title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
                const Expanded(
                  child: Text(
                    'Fees & Payment',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Expanded(
                  child: Text('Total Due Amount\n$_total',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFDDDD),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('pending',
                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            for (final (name, amount, due) in _fees)
              _card(
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold, color: _green)),
                          const SizedBox(height: 8),
                          Text(amount,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold, color: _green)),
                          Text('Due Date : $due',
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                () => _comingSoon('$name details'),
              ),
            const SizedBox(height: 8),
            const Text('Choose Payment Method',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _methodCard(
              'eSewa',
              'Pay with eSewa',
              Image.asset(
                'assets/images/esewa.png',
                width: 44,
                height: 44,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.account_balance_wallet, size: 44, color: _green),
              ),
            ),
            _methodCard(
              'Scan QR Code',
              'Scan and pay using any UPI app',
              const Icon(Icons.qr_code_2, size: 44),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => _comingSoon('$_method payment'),
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Proceed to Pay',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
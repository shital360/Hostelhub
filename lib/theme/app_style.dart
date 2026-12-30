import 'package:material_ui/material_ui.dart';

const kGreen = Color(0xFF13703E);
const kLightGreen = Color(0xFFE8F4EC);
const kBackground = Color(0xFFF4FBF6);

void comingSoon(BuildContext context, String name) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$name coming soon')));
}

/// Back arrow + title used at the top of inner pages.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(onPressed: onBack, icon: const Icon(Icons.arrow_back)),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

/// White bordered row with a leading widget and an arrow.
class AppTile extends StatelessWidget {
  const AppTile({
    super.key,
    required this.leading,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.black87),
        ),
        child: ListTile(
          onTap: onTap,
          leading: leading,
          title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          subtitle: subtitle == null ? null : Text(subtitle!),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}

/// Round photo that shows a person icon until the image is added.
class Avatar extends StatelessWidget {
  const Avatar(this.path, {super.key, this.size = 48});

  final String path;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: size,
          height: size,
          color: kLightGreen,
          child: Icon(Icons.person, size: size * 0.6, color: kGreen),
        ),
      ),
    );
  }
}
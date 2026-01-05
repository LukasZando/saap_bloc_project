import 'package:flutter/material.dart';

class DemoTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final String? subtitle;
  final IconData icon;

  const DemoTile({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.icon = Icons.arrow_forward_ios,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle:
            subtitle != null
                ? Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                : null,
        trailing: Icon(
          icon,
          size: 18,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

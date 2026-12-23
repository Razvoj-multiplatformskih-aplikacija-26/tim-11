import 'package:flutter/material.dart';

class OznakaCekaSlanje extends StatelessWidget {
  const OznakaCekaSlanje({super.key});

  @override
  Widget build(BuildContext context) {
    final boje = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: boje.tertiaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.schedule, size: 14, color: boje.onTertiaryContainer),
          const SizedBox(width: 4),
          Text(
            'Čeka slanje',
            style: TextStyle(fontSize: 12, color: boje.onTertiaryContainer),
          ),
        ],
      ),
    );
  }
}

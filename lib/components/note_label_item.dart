import 'package:flutter/material.dart';
import 'package:x_note/theme/theme.dart';

class NoteLabelItem extends StatelessWidget {
  final String label;
  const NoteLabelItem({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Theme.of(context).colorScheme.activeLabel,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontFamily: 'Geist',
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

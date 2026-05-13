import 'package:flutter/material.dart';

class Circle extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool isPerduced;

  const Circle({
    super.key,
    required this.color,
    this.onTap,
    this.isSelected = false,
    this.isPerduced = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isPerduced ? onTap : null,
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          border: BoxBorder.all(
            width: 1,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: isSelected ? Icon(Icons.check, size: 20, color: Theme.of(context).colorScheme.onPrimary,) : null,
      ),
    );
  }
}

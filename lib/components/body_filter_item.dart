import 'package:flutter/material.dart';
import 'package:x_note/theme/theme.dart';

class BodyFilterItem extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const BodyFilterItem({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: 30,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.activeLabel
              : Theme.of(context).colorScheme.normalLabel,
          border: Border.all(
            width: 1,
            color: Color(0xffafafaf),
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: 'Geist',
            color: isSelected
                ? Theme.of(context).colorScheme.activeText
                : Theme.of(context).colorScheme.normalText,
          ),
        ),
      ),
    );
  }
}
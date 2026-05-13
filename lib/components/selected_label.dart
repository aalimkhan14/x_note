import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SelectedLabel extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const SelectedLabel({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.onPrimary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 1,
            spreadRadius: 1,
            offset: Offset(0, 0), // x, y
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontFamily: 'Geist',
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          SizedBox(width: 8),
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onTap,
              child: SvgPicture.asset(
                'assets/svgs/cancel.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.onPrimaryContainer,
                  BlendMode.srcIn,
                ),
                width: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

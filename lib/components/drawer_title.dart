import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:x_note/theme/theme.dart';

class DrawerTitle extends StatelessWidget {
  const DrawerTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      child: Row(
        spacing: 8,
        children: [
          SvgPicture.asset(Theme.of(context).brightness == Brightness.dark ? 'assets/svgs/dark_x_note.svg' : 'assets/svgs/x_note.svg'),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'x_note',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontFamily: 'Geist',
                  height: 1.5,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ).tr(),
              Text(
                'note_achieve',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontFamily: 'Geist',
                  height: 1.0,
                  color: Theme.of(context).colorScheme.normalText
                ),
              ).tr()
            ],
          ),
        ],
      ),
    );
  }
}

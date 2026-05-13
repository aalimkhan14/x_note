import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:x_note/theme/colors.dart';

class DrawerLabelButton extends StatelessWidget {
  final String icon1;
  final String icon2;
  final String text;
  final bool state;
  final VoidCallback onTap;
  final VoidCallback? onTapIcon2;
  const DrawerLabelButton({
    super.key,
    required this.icon1,
    required this.icon2,
    required this.text,
    required this.state,
    required this.onTap,
    required this.onTapIcon2,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(8),
          border: state && icon2 != ''
              ? Border.all(
                  width: 1,
                  color: Theme.of(context).colorScheme.outline,
                )
              : Border.all(width: 1, color: Colors.transparent),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon1,
              matchTextDirection: true,
              colorFilter: ColorFilter.mode(
                state
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : AppColors.gray400,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Geist',
                color: state
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : AppColors.gray400,
              ),
            ).tr(),
            const Spacer(),

            if (icon2 != '')
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: onTapIcon2,
                  child: SvgPicture.asset(
                    icon2,
                    matchTextDirection: true,
                    colorFilter: ColorFilter.mode(
                      state
                          ? Theme.of(context).colorScheme.onPrimaryContainer
                          : AppColors.gray400,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

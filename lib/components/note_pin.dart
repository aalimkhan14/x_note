import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:x_note/theme/colors.dart';

class NotePin extends StatelessWidget {
  final String path;
  final VoidCallback onPressed;
  final bool isPined;
  const NotePin({
    required this.path,
    required this.onPressed,
    required this.isPined,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(8),
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isPined ? AppColors.white : AppColors.black80,
          borderRadius: BorderRadius.circular(6),
        ),
        child: SvgPicture.asset(path),
      ),
    );
  }
}

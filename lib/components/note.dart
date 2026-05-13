import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:x_note/components/note_label_item.dart';
import 'package:x_note/components/note_pin.dart';
import 'package:x_note/cubit/notes/notes_cubit.dart';
import 'package:x_note/script/ui_tools.dart';
import 'package:x_note/theme/colors.dart';

class Note extends StatelessWidget {
  final Map<String, dynamic> note;
  final VoidCallback onTap;

  const Note({
    super.key,
    required this.onTap,
    required this.note,
  });

  static const List<Color> colors = [
    AppColors.green,
    AppColors.orange,
    AppColors.blue,
  ];

  @override
  Widget build(BuildContext context) {
    final isPinned = note['isPinned'] == 1;
    final labels = (note['labels'] ?? '').toString();
    final colorIndex = note['color'] as int?;
    final noteColor =
        colorIndex != null && colorIndex >= 0 && colorIndex < colors.length
        ? colors[colorIndex]
        : Theme.of(context).colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 195,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: noteColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      UiTools.dateSummarizer(
                        note['createdAt'],
                        context.locale.toString(),
                      ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontFamily: 'Geist',
                        color: colorIndex != null
                            ? AppColors.white
                            : Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                    NotePin(
                      path: isPinned
                          ? 'assets/svgs/pin_dark.svg'
                          : 'assets/svgs/pin_light.svg',
                      isPined: !isPinned,
                      onPressed: () {
                        context.read<NotesCubit>().updatePin(note['id'], isPinned);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  note['title'],
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontFamily: 'Geist',
                    color: colorIndex != null
                        ? AppColors.white
                        : Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  note['description'],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'Geist',
                    color: colorIndex != null
                        ? AppColors.white
                        : Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
            if (labels.isNotEmpty)
              Positioned(
                bottom: 0,
                left: 0,
                child: Wrap(
                  spacing: 8,
                  children: [
                    for (final label in labels.split(','))
                      NoteLabelItem(label: label.trim()),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:x_note/components/drawer_label_button.dart';
import 'package:x_note/components/label_dialog.dart';
import 'package:x_note/cubit/labels/labels_cubit.dart';
import 'package:x_note/cubit/labels/labels_state.dart';
import 'package:x_note/cubit/notes/notes_cubit.dart';
import 'package:x_note/theme/theme.dart';

class DrawerLabels extends StatelessWidget {
  const DrawerLabels({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedFilterLabel = context.select<NotesCubit, String>(
      (c) => c.state.selectedFilterLabel,
    );
    final availableHeight = MediaQuery.of(context).size.height - 270;
    final labelTextStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: 'Geist');

    return SizedBox(
      height: availableHeight < 10 ? 9 : availableHeight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerLabelButton(
            icon1: 'assets/svgs/all_notes.svg',
            icon2: 'assets/svgs/arrow_right.svg',
            text: 'all_notes',
            state: selectedFilterLabel == 'all_notes',
            onTap: () {
              context.read<NotesCubit>().loadNotes();
            },
            onTapIcon2: () {},
          ),
          const SizedBox(height: 20),
          Text(
            'labels',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontFamily: 'Geist',
              color: Theme.of(context).colorScheme.normalText,
            ),
          ).tr(),
          const SizedBox(height: 10),
          Expanded(
            child: BlocBuilder<LabelsCubit, LabelsState>(
              builder: (context, state) {
                if (state.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.labels.isEmpty) {
                  return Center(
                    child: Text(
                      'no_label',
                      style: labelTextStyle,
                    ).tr(),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: state.labels.length,
                  itemBuilder: (context, index) {
                    final label = state.labels[index];
                    final labelName = label['label'] as String;
                    final labelId = label['id'];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: DrawerLabelButton(
                        icon1: 'assets/svgs/note.svg',
                        icon2: 'assets/svgs/pencil.svg',
                        text: labelName,
                        state: selectedFilterLabel == labelName,
                        onTap: () {
                          context.read<NotesCubit>().loadByLabel(labelName);
                        },
                        onTapIcon2: () {
                          showDialog(
                            context: context,
                            builder: (context) => LabelDialog(
                              label: label,
                              isEdit: true,
                              labelId: labelId,
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



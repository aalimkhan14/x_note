import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:x_note/cubit/labels/labels_cubit.dart';
import 'package:x_note/cubit/notes/notes_cubit.dart';
import 'package:x_note/responsive/responsive.dart';
import 'package:x_note/theme/theme.dart';

class LabelDialog extends StatefulWidget {
  final Map<String, dynamic>? label;
  final bool isEdit;
  final int? labelId;
  const LabelDialog({super.key, this.label, this.isEdit = false, this.labelId});

  @override
  State<LabelDialog> createState() => _LabelDialogState();
}

class _LabelDialogState extends State<LabelDialog> {
  late TextEditingController _controller;
  late bool isEmpty;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.label?['label'] ?? '');
    isEmpty = false;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(8)
      ),
      child: SizedBox(
        width: Responsive.isPhone(context) ? null : 350,
        child: Padding(
          
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.isEdit ? 'edit_label' : 'new_label',
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall?.copyWith(fontFamily: 'Geist'),
              ).tr(),
              SizedBox(height: 10,),
              Text( 
                'label_name',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontFamily: 'Geist', color: Theme.of(context).colorScheme.normalText),
              ).tr(),
              TextField(
                controller: _controller,
                autofocus: true,
                cursorColor: Theme.of(context).colorScheme.onPrimaryContainer,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  errorText: isEmpty ? 'hint_error_label'.tr() : null,
                  hint: Text(
                    'hint_label_name',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFamily: 'Geist',
                      color: Theme.of(context).colorScheme.normalText,
                    ),
                  ).tr(),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Theme.of(context).colorScheme.outlineInputBorder,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Theme.of(context).colorScheme.outlineInputBorder,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Theme.of(context).colorScheme.outlineInputBorder,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  )
                ),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (widget.isEdit)
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Theme.of(context).colorScheme.onPrimary
                      ),
                      onPressed: () async {
                        final notesCubit = context.read<NotesCubit>();
                        final labelsCubit = context.read<LabelsCubit>();
                        final navigator = Navigator.of(context);
                        final selectedLabel = notesCubit.state.selectedFilterLabel;
                        await labelsCubit.deleteLabel(widget.labelId!);

                        if (selectedLabel == _controller.text.trim()) {
                          await notesCubit.loadNotes();
                        } else {
                          await notesCubit.refreshNotes();
                        }

                        if (!mounted) return;
                        navigator.pop();
                      },
                      child: Text('delete', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontFamily: 'Geist',),).tr(),
                    ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Theme.of(context).colorScheme.onPrimaryContainer
                    ),
                    onPressed: () async {
                      final text = _controller.text.trim();
                      if (text.isEmpty) {
                        setState(() {
                          isEmpty = true;
                        });
                        return;
                      }

                      final labelsCubit = context.read<LabelsCubit>();
                      final notesCubit = context.read<NotesCubit>();
                      final navigator = Navigator.of(context);

                      if (widget.isEdit) {
                        await labelsCubit.editLabel(
                          widget.labelId!,
                          text,
                        );
                        final oldLabel = widget.label?['label']?.toString() ?? '';
                        notesCubit.renameSelectedLabelIfMatching(oldLabel, text);
                        await notesCubit.refreshNotes();
                      } else {
                        await labelsCubit.addLabel({
                          'label': text,
                          'createdAt': DateTime.now().toIso8601String(),
                          'updatedAt': DateTime.now().toIso8601String(),
                        });
                      }

                      if (!mounted) return;
                      navigator.pop();
                    },
                    child: Text('save_label').tr(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

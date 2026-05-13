import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:x_note/components/circle.dart';
import 'package:x_note/components/selected_label.dart';
import 'package:x_note/cubit/labels/labels_cubit.dart';
import 'package:x_note/cubit/labels/labels_state.dart';
import 'package:x_note/cubit/notes/notes_cubit.dart';
import 'package:x_note/cubit/notes/notes_state.dart';
import 'package:x_note/responsive/responsive.dart';
import 'package:x_note/theme/colors.dart';
import 'package:x_note/theme/theme.dart';

class NewNote extends StatefulWidget {
  const NewNote({super.key});

  @override
  State<NewNote> createState() => _NewNoteState();
}

class _NewNoteState extends State<NewNote> {
  static const List<Color> colorList = [
    AppColors.green,
    AppColors.orange,
    AppColors.blue,
  ];

  bool isPerduced = false;
  int? _syncedNoteId;

  late final TextEditingController titleController;
  late final TextEditingController descriptionController;

  int? get selectedNoteColor =>
      context.read<NotesCubit>().state.selectedNote?['color'] as int?;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncWithSelectedNote());
  }

  void _syncWithSelectedNote() {
    final notesCubit = context.read<NotesCubit>();
    final labelsCubit = context.read<LabelsCubit>();
    final note = notesCubit.state.selectedNote;
    final noteId = note?['id'] as int?;

    if (_syncedNoteId == noteId &&
        titleController.text == (note?['title'] ?? '') &&
        descriptionController.text == (note?['description'] ?? '')) {
      return;
    }

    _syncedNoteId = noteId;
    titleController.text = note?['title']?.toString() ?? '';
    descriptionController.text = note?['description']?.toString() ?? '';

    if (note == null) {
      if (notesCubit.state.selectedLabels.isNotEmpty) {
        notesCubit.clearSelection();
      }
      return;
    }

    final labelsText = note['labels']?.toString() ?? '';
    final nextSelectedLabels = <int>[];

    for (final labelName in labelsText
        .split(',')
        .map((name) => name.trim())
        .where((name) => name.isNotEmpty)) {
      final label = labelsCubit.state.labels.firstWhere(
        (e) => e['label'].toString().trim().toLowerCase() == labelName.toLowerCase(),
        orElse: () => <String, dynamic>{},
      );

      if (label['id'] != null) {
        nextSelectedLabels.add(label['id'] as int);
      }
    }

    if (nextSelectedLabels.length != notesCubit.state.selectedLabels.length ||
        !nextSelectedLabels.every(notesCubit.state.selectedLabels.contains)) {
      notesCubit.setSelectedLabels(nextSelectedLabels);
    }
  }

  Future<void> _saveNote() async {
    final notesCubit = context.read<NotesCubit>();
    final state = notesCubit.state;
    final note = state.selectedNote;
    final title = titleController.text.trim();

    final noteData = <String, dynamic>{
      'title': title,
      'description': descriptionController.text.trim(),
      'color': selectedNoteColor,
      'createdAt': note?['createdAt'] ?? DateTime.now().toIso8601String(),
      'updatedAt': DateTime.now().toIso8601String(),
    };

    if (note?['id'] != null) {
      await notesCubit.updateNote(
        note!['id'] as int,
        noteData,
        state.selectedLabels,
      );
    } else if (title.isNotEmpty) {
      await notesCubit.addNote(noteData, state.selectedLabels);
    }

    if (mounted && Responsive.isPhone(context) && title.isNotEmpty) {
      Navigator.pop(context);
    }

    titleController.clear();
    descriptionController.clear();
    notesCubit.clearSelection();
  }

  Future<void> _deleteNote() async {
    final notesCubit = context.read<NotesCubit>();
    final note = notesCubit.state.selectedNote;
    if (note != null && note['id'] != null) {
      await notesCubit.deleteNote(note['id'] as int);
    }
    notesCubit.clearSelection();
    if (mounted && Responsive.isPhone(context)) {
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotesCubit, NotesState>(
      listenWhen: (previous, current) =>
          previous.selectedNote != current.selectedNote,
      listener: (context, state) {
        _syncWithSelectedNote();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: Responsive.isPhone(context)
              ? IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios, size: 16),
                )
              : null,
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'save') {
                  _saveNote();
                } else if (value == 'delete') {
                  _deleteNote();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'save',
                  child: Row(
                    children: [
                      const Icon(Icons.save, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        context.read<NotesCubit>().state.selectedNote?['id'] ==
                                null
                            ? 'save'
                            : 'save_changes',
                      ).tr(),
                    ],
                  ),
                ),
                if ((context.read<NotesCubit>().state.selectedNote?['id']) !=
                    null)
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        const Icon(Icons.delete, size: 16),
                        const SizedBox(width: 8),
                        Text('delete').tr(),
                      ],
                    ),
                  ),
              ],
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(height: 1, color: Colors.black12),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontFamily: 'Geist',
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
                cursorColor: Theme.of(context).colorScheme.onPrimaryContainer,
                decoration: InputDecoration(
                  hint: Text(
                    'untitled',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontFamily: 'Geist',
                      color: Theme.of(context).colorScheme.normalText,
                    ),
                  ).tr(),
                  border: InputBorder.none,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: descriptionController,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontFamily: 'Geist',
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  maxLines: null,
                  expands: true,
                  cursorColor: Theme.of(context).colorScheme.onPrimaryContainer,
                  decoration: InputDecoration(
                    hint: Text(
                      'description',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.normalText,
                      ),
                    ).tr(),
                    border: InputBorder.none,
                  ),
                ),
              ),
              BlocBuilder<NotesCubit, NotesState>(
                builder: (context, state) {
                  return Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 30,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.selectedLabels.length,
                            itemBuilder: (context, index) {
                              final labelId = state.selectedLabels[index];

                              return BlocBuilder<LabelsCubit, LabelsState>(
                                builder: (context, labelState) {
                                  final label = labelState.labels.firstWhere(
                                    (e) => e['id'] == labelId,
                                    orElse: () => <String, dynamic>{},
                                  );

                                  if (label['id'] == null) {
                                    return const SizedBox();
                                  }

                                  return SelectedLabel(
                                    text: label['label'],
                                    onTap: () {
                                      context.read<NotesCubit>().removeLabel(
                                        labelId,
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  BlocBuilder<LabelsCubit, LabelsState>(
                    builder: (context, state) {
                      return PopupMenuButton<int>(
                        child: Container(
                          width: 35,
                          height: 35,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: SvgPicture.asset(
                            'assets/svgs/label.svg',
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).colorScheme.onPrimaryContainer,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        onSelected: (value) {
                          context.read<NotesCubit>().addLabel(value);
                        },
                        itemBuilder: (context) {
                          return state.labels
                              .map(
                                (label) => PopupMenuItem<int>(
                                  value: label['id'] as int,
                                  child: Text(label['label']),
                                ),
                              )
                              .toList();
                        },
                      );
                    },
                  ),
                  BlocBuilder<NotesCubit, NotesState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          if (isPerduced)
                            GestureDetector(
                              onTap: () => setState(() {
                                isPerduced = false;
                              }),
                              child: Container(
                                width: 30,
                                height: 30,
                                margin: const EdgeInsets.only(bottom: 4),
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: const Color(0xffcccccc),
                                ),
                                child: SvgPicture.asset(
                                  'assets/svgs/cancel.svg',
                                  width: 12,
                                  height: 12,
                                ),
                              ),
                            ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isPerduced = true;
                              });
                            },
                            child: SizedBox(
                              width: isPerduced ? 120 : 60,
                              height: 40,
                              child: Stack(
                                children: [
                                  for (int i = 0; i < colorList.length; i++)
                                    Positioned(
                                      right: isPerduced
                                          ? (40 * i).toDouble()
                                          : (40 * i / 4).toDouble(),
                                      child: Circle(
                                        color: colorList[i],
                                        isSelected: isPerduced &&
                                            state.selectedNote?['color'] == i,
                                        isPerduced: isPerduced,
                                        onTap: () {
                                          context.read<NotesCubit>().selectColor(i);
                                        },
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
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

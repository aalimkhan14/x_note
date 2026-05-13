import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:x_note/components/body_filter_item.dart';
import 'package:x_note/components/drawer_labels.dart';
import 'package:x_note/components/drawer_title.dart';
import 'package:x_note/components/drawer_user.dart';
import 'package:x_note/components/note.dart';
import 'package:x_note/components/profile_dialog.dart';
import 'package:x_note/cubit/labels/labels_cubit.dart';
import 'package:x_note/cubit/labels/labels_state.dart';
import 'package:x_note/cubit/notes/notes_cubit.dart';
import 'package:x_note/cubit/notes/notes_state.dart';
import 'package:x_note/responsive/responsive.dart';
import 'package:x_note/screen/new_note.dart';
import 'package:x_note/theme/colors.dart';

class Notes extends StatefulWidget {
  const Notes({super.key});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  Future<void> checkUsername() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('isNotLogined') ?? true) {
      await prefs.setBool('isNotLogined', false);

      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder: (context) => const ProfileDialog(),
        );
      });
    }
  }

  @override
  void initState() {
    super.initState();
    checkUsername();
  }

  @override
  Widget build(BuildContext context) {
    final selectedFilterLabel = context.select<NotesCubit, String>(
      (cubit) => cubit.state.selectedFilterLabel,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Responsive.isPhone(context) || Responsive.isTablet(context)
            ? Builder(
                builder: (context) => IconButton(
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  icon: Icon(Icons.menu, size: 24),
                ),
              )
            : null,
        title: Responsive.isDesktop(context)
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<NotesCubit, NotesState>(
                    builder: (context, state) {
                      return Text(
                        selectedFilterLabel,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontFamily: 'Geist'),
                      ).tr();
                    },
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.onPrimaryContainer,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      side: const BorderSide(color: Colors.grey, width: 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      context.read<NotesCubit>().clearSelection();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(bottom: context.locale.toString() == 'en'? 0: 6),
                      child: Text(
                        'new',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontFamily: 'Geist',
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ).tr(),
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(Theme.of(context).brightness == Brightness.dark ? 'assets/svgs/dark_x_note.svg' : 'assets/svgs/x_note.svg',
                    width: 36,
                    height: 36,
                  ),
                  SizedBox(width: 8),
                  Text('x_note', style: TextStyle(fontFamily: 'Geist')).tr(),
                ],
              ),
      ),
      body: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 0),
                  child: TextField(
                    cursorColor: AppColors.black70,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(fontFamily: 'Geist'),
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(vertical: 12.5),
                      hint: Text(
                        'search_note',
                        style: TextStyle(fontFamily: 'Geist'),
                      ).tr(),
                      prefixIcon: SizedBox(
                        width: 24,
                        height: 24,
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/svgs/search.svg',
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Color(0xffcccccc)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Color(0xffcccccc)),
                      ),
                    ),
                    onChanged: (value) {
                      context.read<NotesCubit>().loadBySearch(value.trim());
                    },
                  ),
                ),

                SizedBox(height: 10),

                if (!Responsive.isDesktop(context))
                  SizedBox(
                    height: 30, // height of your filter row
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: BlocBuilder<LabelsCubit, LabelsState>(
                        builder: (context, state) {
                          final notesCubit = context.watch<NotesCubit>();

                          return Row(
                            children: [
                              BodyFilterItem(
                                text: 'all_notes'.tr(),
                                isSelected:
                                    selectedFilterLabel == 'all_notes',
                                onTap: () {
                                  notesCubit.loadNotes();
                                },
                              ),
                              SizedBox(width: 8),
                              ...state.labels.map((label) {
                                return Padding(
                                  padding: EdgeInsets.only(right: 8),
                                  child: BodyFilterItem(
                                    text: label['label'],
                                    isSelected:
                                        selectedFilterLabel == label['label'],
                                    onTap: () {
                                      notesCubit.loadByLabel(
                                        label['label'].toString(),
                                      );
                                    },
                                  ),
                                );
                              }),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                SizedBox(height: 10),
                Expanded(
                  child: BlocBuilder<NotesCubit, NotesState>(
                    builder: (context, state) {
                      if (state.loading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state.notes.isEmpty) {
                        return Center(
                          child: Text(
                            'no_note',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontFamily: 'Geist'),
                          ).tr(),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                        itemCount: state.notes.length,
                        itemBuilder: (context, index) {
                          final note = state.notes[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Note(
                              note: note,
                              onTap: () {
                                context.read<NotesCubit>().selectNote(note);
                                if (Responsive.isPhone(context)) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => NewNote(),
                                    ),
                                  );
                                }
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
          ),
        ],
      ),

      drawer: Responsive.isPhone(context) || Responsive.isTablet(context)
          ? Drawer(
              child: Padding(
                padding: EdgeInsetsGeometry.fromLTRB(10, 30, 10, 0),
                child: Column(
                  children: [
                    DrawerTitle(),
                    DrawerLabels(),
                    Spacer(),
                    DrawerUser(),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            )
          : null,

      floatingActionButton: Responsive.isPhone(context)
          ? FloatingActionButton(
              onPressed: () {
                context.read<NotesCubit>().clearSelection();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NewNote()),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}

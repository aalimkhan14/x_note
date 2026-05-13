import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:x_note/cubit/notes/notes_state.dart';
import 'package:x_note/database/app_database.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(const NotesState());

  Future<void> loadNotes() async {
    await _loadFilteredNotes(
      selectedFilterLabel: 'all_notes',
      searchQuery: '',
    );
  }

  Future<void> refreshNotes() async {
    await _loadFilteredNotes(
      selectedFilterLabel: state.selectedFilterLabel,
      searchQuery: state.searchQuery,
    );
  }

  Future<void> loadBySearch(String search) async {
    await _loadFilteredNotes(
      selectedFilterLabel: state.selectedFilterLabel,
      searchQuery: search.trim(),
    );
  }

  Future<void> loadByLabel(String label) async {
    await _loadFilteredNotes(
      selectedFilterLabel: label,
      searchQuery: state.searchQuery,
    );
  }

  Future<void> addNote(Map<String, dynamic> note, List<int> labelIds) async {
    final db = await AppDatabase.db;

    await db.transaction((txn) async {
      final noteId = await txn.insert('notes', note);

      for (final labelId in labelIds) {
        await txn.insert('note_labels', {
          'note_id': noteId,
          'label_id': labelId,
        });
      }
    });

    await refreshNotes();
  }

  Future<void> deleteNote(int id) async {
    final db = await AppDatabase.db;
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
    await refreshNotes();
  }

  Future<void> updateNote(
    int id,
    Map<String, dynamic> note,
    List<int> labelIds,
  ) async {
    final db = await AppDatabase.db;

    await db.transaction((txn) async {
      await txn.update('notes', note, where: 'id = ?', whereArgs: [id]);
      await txn.delete('note_labels', where: 'note_id = ?', whereArgs: [id]);

      for (final labelId in labelIds) {
        await txn.insert('note_labels', {'note_id': id, 'label_id': labelId});
      }
    });

    await refreshNotes();
  }

  Future<void> updatePin(int id, bool isPinned) async {
    final db = await AppDatabase.db;

    await db.update(
      'notes',
      {
        'isPinned': isPinned ? 0 : 1,
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );

    await refreshNotes();
  }

  void selectNote(Map<String, dynamic> note) {
    emit(state.copyWith(selectedNote: note, selectedLabels: []));
  }

  void clearSelection() {
    emit(state.copyWith(clearSelectedNote: true, selectedLabels: []));
  }

  void addLabel(int labelId) {
    if (!state.selectedLabels.contains(labelId)) {
      emit(state.copyWith(selectedLabels: [...state.selectedLabels, labelId]));
    }
  }

  void removeLabel(int labelId) {
    emit(
      state.copyWith(
        selectedLabels: [...state.selectedLabels.where((e) => e != labelId)],
      ),
    );
  }

  void setSelectedLabels(List<int> labelIds) {
    emit(state.copyWith(selectedLabels: labelIds));
  }

  void selectColor(int color) {
    emit(
      state.copyWith(selectedNote: {...?state.selectedNote, 'color': color}),
    );
  }

  void renameSelectedLabelIfMatching(String oldLabel, String newLabel) {
    if (state.selectedFilterLabel == oldLabel) {
      emit(state.copyWith(selectedFilterLabel: newLabel));
    }
  }

  Future<void> _loadFilteredNotes({
    required String selectedFilterLabel,
    required String searchQuery,
  }) async {
    emit(
      state.copyWith(
        loading: true,
        selectedFilterLabel: selectedFilterLabel,
        searchQuery: searchQuery,
      ),
    );

    final db = await AppDatabase.db;
    final whereClauses = <String>[];
    final args = <Object?>[];

    if (searchQuery.isNotEmpty) {
      whereClauses.add('(notes.title LIKE ? OR notes.description LIKE ?)');
      args.add('%$searchQuery%');
      args.add('%$searchQuery%');
    }

    if (selectedFilterLabel != 'all_notes') {
      whereClauses.add('EXISTS ('
          'SELECT 1 FROM note_labels nl '
          'INNER JOIN labels l ON l.id = nl.label_id '
          'WHERE nl.note_id = notes.id AND l.label = ?'
          ')');
      args.add(selectedFilterLabel);
    }

    final whereSql = whereClauses.isEmpty
        ? ''
        : 'WHERE ${whereClauses.join(' AND ')}';

    final data = await db.rawQuery(
      '''
      SELECT 
        notes.*,
        GROUP_CONCAT(DISTINCT labels.label) as labels
      FROM notes
      LEFT JOIN note_labels 
        ON notes.id = note_labels.note_id
      LEFT JOIN labels 
        ON labels.id = note_labels.label_id
      $whereSql
      GROUP BY notes.id
      ORDER BY notes.isPinned DESC, notes.createdAt DESC
      ''',
      args,
    );

    emit(
      state.copyWith(
        notes: data,
        loading: false,
        selectedFilterLabel: selectedFilterLabel,
        searchQuery: searchQuery,
      ),
    );
  }
}

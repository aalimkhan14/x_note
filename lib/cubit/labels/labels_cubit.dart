import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:x_note/cubit/labels/labels_state.dart';
import 'package:x_note/database/app_database.dart';

class LabelsCubit extends Cubit<LabelsState> {
  LabelsCubit() : super(const LabelsState());

  // Load all labels
  Future<void> loadLabels() async {
    emit(state.copyWith(loading: true));

    final db = await AppDatabase.db;
    final data = await db.query('labels');

    emit(state.copyWith(labels: data, loading: false));
  }

  // Add label
  Future<void> addLabel(Map<String, dynamic> label) async {
    emit(state.copyWith(loading: true));

    final db = await AppDatabase.db;
    await db.insert('labels', label);

    await loadLabels();
  }

  // Delete label
  Future<void> deleteLabel(int id) async {
    final db = await AppDatabase.db;
    await db.delete('labels', where: 'id = ?', whereArgs: [id]);

    await loadLabels();
    
  }

  // Edit Label
  Future<void> editLabel(int id, String newLabel) async {
    final db = await AppDatabase.db;
    await db.update(
      'labels',
      {
        'label': newLabel,
        'updatedAt': DateTime.now().toIso8601String(),  
      },
      where: 'id = ?',
      whereArgs: [id],
    );
    await loadLabels();
    
  }
}

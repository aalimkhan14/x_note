import 'package:equatable/equatable.dart';

class NotesState extends Equatable {
  final List<Map<String, dynamic>> notes;
  final bool loading;
  final Map<String, dynamic>? selectedNote;
  final List<int> selectedLabels;
  final String selectedFilterLabel;
  final String searchQuery;

  const NotesState({
    this.notes = const [],
    this.loading = false,
    this.selectedNote,
    this.selectedLabels = const [],
    this.selectedFilterLabel = 'all_notes',
    this.searchQuery = '',
  });

  NotesState copyWith({
    List<Map<String, dynamic>>? notes,
    bool? loading,
    Map<String, dynamic>? selectedNote,
    bool clearSelectedNote = false,
    List<int>? selectedLabels,
    String? selectedFilterLabel,
    String? searchQuery,
  }) {
    return NotesState(
      notes: notes ?? this.notes,
      loading: loading ?? this.loading,
      selectedNote: clearSelectedNote ? null : (selectedNote ?? this.selectedNote),
      selectedLabels: selectedLabels ?? this.selectedLabels,
      selectedFilterLabel: selectedFilterLabel ?? this.selectedFilterLabel,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    notes,
    loading,
    selectedNote,
    selectedLabels,
    selectedFilterLabel,
    searchQuery,
  ];
}

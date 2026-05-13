import 'package:equatable/equatable.dart';

class LabelsState extends Equatable {
  final List<Map<String, dynamic>> labels;
  final bool loading;

  const LabelsState({
    this.labels = const [],
    this.loading = false,
  });

  LabelsState copyWith({
    List<Map<String, dynamic>>? labels,
    bool? loading,
  }) {
    return LabelsState(
      labels: labels ?? this.labels,
      loading: loading ?? this.loading,
    );
  }

  @override
  List<Object?> get props => [labels, loading];
}
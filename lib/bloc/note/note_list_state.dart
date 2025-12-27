class ListState {
  final List<String> notes;

  const ListState({this.notes = const []});

  ListState copyWith({
    List<String>? notes,
  }) {
    return ListState(
      notes: notes ?? this.notes,
    );
  }
}
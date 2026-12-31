class RevisionTopic {
  const RevisionTopic({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final bool isCompleted;

  RevisionTopic copyWith({bool? isCompleted}) {
    return RevisionTopic(
      id: id,
      title: title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

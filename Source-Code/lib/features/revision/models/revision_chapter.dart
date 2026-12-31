import 'revision_topic.dart';

class RevisionChapter {
  const RevisionChapter({
    required this.id,
    required this.title,
    required this.topics,
  });

  final String id;
  final String title;
  final List<RevisionTopic> topics;

  int get completedTopics => topics.where((topic) => topic.isCompleted).length;

  double get progress => topics.isEmpty ? 0 : completedTopics / topics.length;
}

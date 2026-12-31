import 'revision_chapter.dart';

enum SubjectIcon { science, mathematics, history, language }

class RevisionSubject {
  const RevisionSubject({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.chapters,
  });

  final String id;
  final String name;
  final String description;
  final SubjectIcon icon;
  final List<RevisionChapter> chapters;

  int get totalTopics =>
      chapters.fold(0, (total, chapter) => total + chapter.topics.length);

  int get completedTopics =>
      chapters.fold(0, (total, chapter) => total + chapter.completedTopics);

  double get progress => totalTopics == 0 ? 0 : completedTopics / totalTopics;
}

import 'package:material_ui/material_ui.dart';

import '../../../../widgets/checklist_tile.dart';
import '../../controller/revision_controller.dart';
import '../../models/revision_subject.dart';

class SubjectDetailScreen extends StatelessWidget {
  const SubjectDetailScreen({
    super.key,
    required this.subject,
    required this.controller,
  });

  final RevisionSubject subject;
  final RevisionController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final latestSubject = controller.subjects.firstWhere(
          (item) => item.id == subject.id,
        );
        final colors = Theme.of(context).colorScheme;

        return Scaffold(
          appBar: AppBar(title: Text(latestSubject.name)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Card(
                color: colors.secondaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        latestSubject.description,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: latestSubject.progress,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${latestSubject.completedTopics} of ${latestSubject.totalTopics} topics complete',
                        style: TextStyle(color: colors.onSecondaryContainer),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              for (final chapter in latestSubject.chapters) ...[
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        chapter.title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Text(
                      '${chapter.completedTopics}/${chapter.topics.length}',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                for (final topic in chapter.topics)
                  ChecklistTile(
                    title: topic.title,
                    isCompleted: topic.isCompleted,
                    onChanged: (isCompleted) {
                      controller.setTopicCompleted(topic.id, isCompleted);
                    },
                  ),
                const SizedBox(height: 16),
              ],
            ],
          ),
        );
      },
    );
  }
}

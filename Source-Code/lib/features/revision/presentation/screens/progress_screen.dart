import 'package:material_ui/material_ui.dart';

import '../../../../widgets/progress_card.dart';
import '../../controller/revision_controller.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, required this.controller});

  final RevisionController controller;

  Future<void> _confirmReset(BuildContext context) async {
    final shouldReset = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset revision progress?'),
        content: const Text('All completed topics will be marked incomplete.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (shouldReset == true) {
      await controller.resetProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    final subjects = controller.subjects;
    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          ProgressCard(
            completed: controller.completedTopics,
            total: controller.totalTopics,
          ),
          const SizedBox(height: 20),
          Text(
            'By subject',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          for (final subject in subjects)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: Text(
                  subject.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: LinearProgressIndicator(
                    value: subject.progress,
                    minHeight: 7,
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
                trailing: Text(
                  '${subject.completedTopics}/${subject.totalTopics}',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: controller.completedTopics == 0
                ? null
                : () => _confirmReset(context),
            icon: const Icon(Icons.restart_alt),
            label: const Text('Reset progress'),
          ),
        ],
      ),
    );
  }
}

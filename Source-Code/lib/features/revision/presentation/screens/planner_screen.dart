import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_design.dart';
import '../../controller/revision_controller.dart';

class PlannerScreen extends StatelessWidget {
  const PlannerScreen({super.key, required this.controller});

  final RevisionController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final remaining = controller.totalTopics - controller.completedTopics;

    return Scaffold(
      appBar: AppBar(title: const Text('Planner')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        children: [
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Revision week',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: colors.onPrimaryContainer),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '$remaining topics remain in your checklist',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: colors.onPrimaryContainer),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Text('Today', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          for (final subject in controller.subjects)
            Card(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(subject.name),
                subtitle: Text(
                  '${subject.totalTopics - subject.completedTopics} topics remaining',
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
        ],
      ),
    );
  }
}

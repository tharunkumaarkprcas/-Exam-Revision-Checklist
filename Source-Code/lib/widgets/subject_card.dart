import 'package:material_ui/material_ui.dart';

import '../features/revision/models/revision_subject.dart';
import '../theme/app_design.dart';

class SubjectCard extends StatelessWidget {
  const SubjectCard({super.key, required this.subject, required this.onTap});

  final RevisionSubject subject;
  final VoidCallback onTap;

  IconData get _icon {
    switch (subject.icon) {
      case SubjectIcon.science:
        return Icons.science_outlined;
      case SubjectIcon.mathematics:
        return Icons.calculate_outlined;
      case SubjectIcon.history:
        return Icons.account_balance_outlined;
      case SubjectIcon.language:
        return Icons.translate_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: Icon(_icon, color: colors.onSecondaryContainer),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                subject.name,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                subject.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
              const Spacer(),
              LinearProgressIndicator(
                value: subject.progress,
                minHeight: 6,
                borderRadius: BorderRadius.circular(6),
              ),
              const SizedBox(height: 8),
              Text(
                '${subject.completedTopics}/${subject.totalTopics} topics',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

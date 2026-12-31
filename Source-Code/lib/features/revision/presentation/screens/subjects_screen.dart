import 'package:material_ui/material_ui.dart';

import '../../../../widgets/subject_card.dart';
import '../../../../theme/app_design.dart';
import '../../controller/revision_controller.dart';
import 'subject_detail_screen.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key, required this.controller});

  final RevisionController controller;

  @override
  Widget build(BuildContext context) {
    final subjects = controller.subjects;
    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 700 ? 3 : 2;
          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.sm,
              AppSpacing.xl,
              AppSpacing.xxl,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            itemCount: subjects.length,
            itemBuilder: (context, index) {
              final subject = subjects[index];
              return SubjectCard(
                subject: subject,
                onTap: () {
                  Navigator.of(context).push(
                    PageRouteBuilder<void>(
                      transitionDuration: const Duration(milliseconds: 220),
                      reverseTransitionDuration: const Duration(
                        milliseconds: 180,
                      ),
                      pageBuilder: (_, animation, secondaryAnimation) =>
                          SubjectDetailScreen(
                            subject: subject,
                            controller: controller,
                          ),
                      transitionsBuilder:
                          (_, animation, secondaryAnimation, child) {
                            final curved = CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOutCubic,
                            );
                            return FadeTransition(
                              opacity: curved,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.02),
                                  end: Offset.zero,
                                ).animate(curved),
                                child: child,
                              ),
                            );
                          },
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

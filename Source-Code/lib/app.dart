import 'package:material_ui/material_ui.dart';

import 'features/revision/controller/revision_controller.dart';
import 'features/revision/presentation/screens/progress_screen.dart';
import 'features/revision/presentation/screens/revision_home_screen.dart';
import 'features/revision/presentation/screens/subjects_screen.dart';
import 'theme/app_theme.dart';

class RevisaApp extends StatefulWidget {
  const RevisaApp({super.key, this.controller});

  final RevisionController? controller;

  @override
  State<RevisaApp> createState() => _RevisaAppState();
}

class _RevisaAppState extends State<RevisaApp> {
  late final RevisionController _controller;
  late final bool _ownsController;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? RevisionController();
    _controller.load();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REVISA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Scaffold(
            body: IndexedStack(
              index: _selectedIndex,
              children: [
                RevisionHomeScreen(controller: _controller),
                SubjectsScreen(controller: _controller),
                ProgressScreen(controller: _controller),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() => _selectedIndex = index);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.auto_stories_outlined),
                  selectedIcon: Icon(Icons.auto_stories),
                  label: 'Subjects',
                ),
                NavigationDestination(
                  icon: Icon(Icons.donut_large_outlined),
                  selectedIcon: Icon(Icons.donut_large),
                  label: 'Progress',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

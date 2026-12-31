import 'package:material_ui/material_ui.dart';

import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/onboarding_service.dart';
import 'features/revision/controller/revision_controller.dart';
import 'features/revision/presentation/screens/planner_screen.dart';
import 'features/revision/presentation/screens/profile_screen.dart';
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
  final OnboardingService _onboardingService = OnboardingService();
  bool _onboardingLoaded = false;
  bool _showOnboarding = true;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? RevisionController();
    _controller.load();
    _loadOnboarding();
  }

  Future<void> _loadOnboarding() async {
    final completed = await _onboardingService.isCompleted();
    if (!mounted) return;
    setState(() {
      _showOnboarding = !completed;
      _onboardingLoaded = true;
    });
  }

  void _finishOnboarding() {
    setState(() => _showOnboarding = false);
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _selectDestination(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REVISA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: !_onboardingLoaded
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : _showOnboarding
          ? OnboardingScreen(onFinished: _finishOnboarding)
          : AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final pages = <Widget>[
                  RevisionHomeScreen(controller: _controller),
                  SubjectsScreen(controller: _controller),
                  PlannerScreen(controller: _controller),
                  ProgressScreen(controller: _controller),
                  const ProfileScreen(),
                ];

                return LayoutBuilder(
                  builder: (context, constraints) {
                    final wideLayout = constraints.maxWidth >= 900;

                    if (wideLayout) {
                      return Scaffold(
                        body: Row(
                          children: [
                            NavigationRail(
                              selectedIndex: _selectedIndex,
                              onDestinationSelected: _selectDestination,
                              labelType: NavigationRailLabelType.all,
                              leading: const Padding(
                                padding: EdgeInsets.only(top: 12, bottom: 18),
                                child: Text(
                                  'REVISA',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                              ),
                              destinations: const [
                                NavigationRailDestination(
                                  icon: Icon(Icons.home_outlined),
                                  selectedIcon: Icon(Icons.home),
                                  label: Text('Home'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.auto_stories_outlined),
                                  selectedIcon: Icon(Icons.auto_stories),
                                  label: Text('Subjects'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.calendar_month_outlined),
                                  selectedIcon: Icon(Icons.calendar_month),
                                  label: Text('Planner'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.donut_large_outlined),
                                  selectedIcon: Icon(Icons.donut_large),
                                  label: Text('Progress'),
                                ),
                                NavigationRailDestination(
                                  icon: Icon(Icons.person_outline),
                                  selectedIcon: Icon(Icons.person),
                                  label: Text('Profile'),
                                ),
                              ],
                            ),
                            const VerticalDivider(width: 1),
                            Expanded(
                              child: _TabPageTransition(
                                selectedIndex: _selectedIndex,
                                pages: pages,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Scaffold(
                      body: _TabPageTransition(
                        selectedIndex: _selectedIndex,
                        pages: pages,
                      ),
                      bottomNavigationBar: NavigationBar(
                        selectedIndex: _selectedIndex,
                        onDestinationSelected: _selectDestination,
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
                            icon: Icon(Icons.calendar_month_outlined),
                            selectedIcon: Icon(Icons.calendar_month),
                            label: 'Planner',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.donut_large_outlined),
                            selectedIcon: Icon(Icons.donut_large),
                            label: 'Progress',
                          ),
                          NavigationDestination(
                            icon: Icon(Icons.person_outline),
                            selectedIcon: Icon(Icons.person),
                            label: 'Profile',
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

class _TabPageTransition extends StatefulWidget {
  const _TabPageTransition({required this.selectedIndex, required this.pages});

  final int selectedIndex;
  final List<Widget> pages;

  @override
  State<_TabPageTransition> createState() => _TabPageTransitionState();
}

class _TabPageTransitionState extends State<_TabPageTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.012),
      end: Offset.zero,
    ).animate(_fade);
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant _TabPageTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: IndexedStack(
          index: widget.selectedIndex,
          children: widget.pages,
        ),
      ),
    );
  }
}

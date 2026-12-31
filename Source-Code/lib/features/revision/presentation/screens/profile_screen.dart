import 'package:material_ui/material_ui.dart';

import '../../../auth/auth_screen.dart';
import '../../../auth/demo_auth_service.dart';
import '../../../../theme/app_design.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authService = DemoAuthService();
  DemoUser? _user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await _authService.getCurrentUser();
    if (!mounted) return;
    setState(() => _user = user);
  }

  Future<void> _openAuth() async {
    final user = await Navigator.of(context).push<DemoUser>(
      MaterialPageRoute(builder: (_) => AuthScreen(service: _authService)),
    );
    if (user != null && mounted) {
      setState(() => _user = user);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Demo profile saved on this device'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    setState(() => _user = null);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: colors.primaryContainer,
                  child: Icon(
                    Icons.person_outline,
                    size: 38,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  _user?.name ?? 'Student',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _user?.email ?? 'REVISA learner',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          Card(
            child: Column(
              children: [
                ListTile(
                  onTap: _openAuth,
                  leading: Icon(
                    _user == null
                        ? Icons.account_circle_outlined
                        : Icons.manage_accounts_outlined,
                  ),
                  title: Text(
                    _user == null
                        ? 'Local demo account'
                        : 'Update local demo profile',
                  ),
                  subtitle: const Text('Not production-secure authentication'),
                  trailing: const Icon(Icons.chevron_right),
                ),
                const Divider(height: 1),
                if (_user != null) ...[
                  ListTile(
                    onTap: _logout,
                    leading: const Icon(Icons.logout),
                    title: const Text('Clear demo profile'),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                  const Divider(height: 1),
                ],
                ListTile(
                  leading: Icon(Icons.school_outlined),
                  title: const Text('Exam preparation'),
                  subtitle: const Text('Personal revision workspace'),
                  trailing: const Icon(Icons.chevron_right),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Appearance'),
                  subtitle: const Text('Follows system theme'),
                  trailing: const Icon(Icons.chevron_right),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(Icons.notifications_outlined),
                  title: Text('Study reminders'),
                  subtitle: Text('Coming soon'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

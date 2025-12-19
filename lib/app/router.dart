import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/features/home/page/home_page.dart';
import 'package:trilha_universal/features/home/widgets/menu_item.dart';
import 'package:trilha_universal/features/progress/progress_page.dart';
import 'package:trilha_universal/features/register/register_page.dart';

final _userPrefs = UserPrefsService();

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        final registered = await _userPrefs.isRegistered();
        return registered ? '/home' : '/register';
      },
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),

    GoRoute(path: '/home', builder: (context, state) => const HomePage()),

    GoRoute(
      path: '/jejum-daniel',
      builder: (context, state) => const ProgressPage(
        menuItem: MenuItem(
          image: 'assets/images/jejum-daniel-logo.png',
          route: '/jejum-daniel',
          label: 'Jejum de Daniel',
          stepIndex: 0,
        ),
      ),
    ),
    GoRoute(
      path: '/intellimen',
      builder: (context, state) => const ProgressPage(
        menuItem: MenuItem(
          image: 'assets/images/intellimen-logo.png',
          route: '/intellimen',
          label: 'Intellimen',
          stepIndex: 1,
        ),
      ),
    ),
    GoRoute(
      path: '/godllywood',
      builder: (context, state) => const ProgressPage(
        menuItem: MenuItem(
          image: 'assets/images/godllywood-logo.png',
          route: '/godllywood',
          label: 'Godllywood',
          stepIndex: 1,
        ),
      ),
    ),
  ],
);

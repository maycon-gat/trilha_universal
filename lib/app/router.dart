import 'package:go_router/go_router.dart';
import 'package:trilha_universal/core/services/user_prefs_service.dart';
import 'package:trilha_universal/features/godllywood/page/godllywood_page.dart';
import 'package:trilha_universal/features/home/page/home_page.dart';
import 'package:trilha_universal/features/intellimen/page/intellimen_page.dart';
import 'package:trilha_universal/features/jejum_daniel/page/jejum_daniel_page.dart';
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
      builder: (context, state) => const JejumDanielPage(),
    ),
    GoRoute(
      path: '/intellimen',
      builder: (context, state) => const IntellimenPage(),
    ),
    GoRoute(
      path: '/godllywood',
      builder: (context, state) => const GodllywoodPage(),
    ),
  ],
);

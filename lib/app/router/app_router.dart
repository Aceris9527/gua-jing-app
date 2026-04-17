import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations_x.dart';
import '../presentation/root_shell_screen.dart';
import '../../features/daily_reading/presentation/daily_reading_placeholder_screen.dart';
import '../../features/divination/presentation/divination_screen.dart';
import '../../features/history/presentation/history_list_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/legal/presentation/legal_placeholder_screen.dart';
import '../../features/me/presentation/me_screen.dart';
import '../../features/result/presentation/history_result_screen.dart';
import '../../features/result/presentation/result_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return RootShellScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/me',
                builder: (context, state) => const MeScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/divination',
        builder: (context, state) => const DivinationScreen(),
      ),
      GoRoute(
        path: '/result',
        builder: (context, state) => const ResultScreen(),
      ),
      GoRoute(
        path: '/daily-reading',
        builder: (context, state) => const DailyReadingPlaceholderScreen(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const HistoryListScreen(),
      ),
      GoRoute(
        path: '/history/:id',
        builder: (context, state) {
          return HistoryResultScreen(entryId: state.pathParameters['id']!);
        },
      ),
      GoRoute(
        path: '/privacy-policy',
        builder: (context, state) => LegalPlaceholderScreen(
          title: context.l10n.privacyPolicyTitle,
          message: context.l10n.privacyPolicyPlaceholder,
        ),
      ),
      GoRoute(
        path: '/user-agreement',
        builder: (context, state) => LegalPlaceholderScreen(
          title: context.l10n.userAgreementTitle,
          message: context.l10n.userAgreementPlaceholder,
        ),
      ),
    ],
  );
});

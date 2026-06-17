import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../presentation/pages/splash/splash_page.dart';
import '../presentation/pages/auth/login/login_page.dart';
import '../presentation/pages/auth/register/register_page.dart';
import '../presentation/pages/auth/forgot_password/forgot_password_page.dart';
import '../presentation/pages/home/home_page.dart';
import '../presentation/pages/calculator/baker_percentage/baker_percentage_page.dart';
import '../presentation/pages/calculator/hydration/hydration_page.dart';
import '../presentation/pages/recipe/recipe_list/recipe_list_page.dart';
import '../presentation/pages/recipe/recipe_detail/recipe_detail_page.dart';
import '../presentation/pages/community/feed/community_feed_page.dart';
import '../presentation/pages/starter_tracker/starter_list/starter_list_page.dart';
import '../presentation/pages/fermentation_timer/timer_page.dart';
import '../presentation/pages/journal/journal_list/journal_list_page.dart';
import '../presentation/pages/profile/my_profile/profile_page.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      // Auth Routes
      GoRoute(
        path: '/auth/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/auth/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/auth/forgot-password',
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      // Home Route
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      // Recipe Routes
      GoRoute(
        path: '/recipe',
        name: 'recipeList',
        builder: (context, state) => const RecipeListPage(),
      ),
      GoRoute(
        path: '/recipe/:id',
        name: 'recipeDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return RecipeDetailPage(recipeId: id);
        },
      ),
      // Calculator Routes
      GoRoute(
        path: '/calculator/baker-percentage',
        name: 'bakerPercentageCalculator',
        builder: (context, state) => const BakerPercentagePage(),
      ),
      GoRoute(
        path: '/calculator/hydration',
        name: 'hydrationCalculator',
        builder: (context, state) => const HydrationPage(),
      ),
      // Starter Routes
      GoRoute(
        path: '/starter',
        name: 'starterList',
        builder: (context, state) => const StarterListPage(),
      ),
      GoRoute(
        path: '/starter/:id',
        name: 'starterDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return Placeholder(); // Phase 4
        },
      ),
      // Timer Route
      GoRoute(
        path: '/timer',
        name: 'timer',
        builder: (context, state) => const TimerPage(),
      ),
      // Journal Routes
      GoRoute(
        path: '/journal',
        name: 'journalList',
        builder: (context, state) => const JournalListPage(),
      ),
      GoRoute(
        path: '/journal/:id',
        name: 'journalDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return Placeholder(); // Phase 4
        },
      ),
      // Community Routes
      GoRoute(
        path: '/community',
        name: 'community',
        builder: (context, state) => const CommunityFeedPage(),
      ),
      GoRoute(
        path: '/community/post/:id',
        name: 'communityPostDetail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return Placeholder(); // Phase 4
        },
      ),
      // Profile Routes
      GoRoute(
        path: '/profile',
        name: 'myProfile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/profile/:userId',
        name: 'userProfile',
        builder: (context, state) {
          final userId = state.pathParameters['userId']!;
          return Placeholder(); // Phase 4
        },
      ),
      GoRoute(
        path: '/profile/edit',
        name: 'editProfile',
        builder: (context, state) {
          return Placeholder(); // Phase 4
        },
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) {
          return Placeholder(); // Phase 4
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Text('Page not found: ${state.location}'),
      ),
    ),
  );
});

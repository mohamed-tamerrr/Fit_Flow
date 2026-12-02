import 'package:go_router/go_router.dart';
import 'package:fit_flow/core/routing/app_routes.dart';
import 'package:fit_flow/features/splash/ui/views/splash_view.dart';
import 'package:fit_flow/features/onboarding/ui/views/onboarding_view.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashPath,
    routes: [
      GoRoute(
        path: AppRoutes.splashPath,
        name: AppRoutes.splash,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppRoutes.onboardingPath,
        name: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingView(),
      ),
    ],
  );
}

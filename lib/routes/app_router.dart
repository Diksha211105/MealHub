import 'package:go_router/go_router.dart';
import 'package:mealhub/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:mealhub/features/auth/presentation/screens/register_screen.dart';
import 'package:mealhub/features/home/presentation/screens/active_mess_screen.dart';
import 'package:mealhub/features/home/presentation/screens/history_screen.dart';
import 'package:mealhub/features/home/presentation/screens/profile_screen.dart';
import 'package:mealhub/features/home/presentation/screens/home_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import 'route_names.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteNames.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: RouteNames.activeMess,
      builder: (context, state) => const ActiveMessScreen(),
    ),
    GoRoute(
      path: RouteNames.history,
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: RouteNames.profile,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: RouteNames.forgotPassword,
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: RouteNames.register,
      builder: (context, state) => const RegisterScreen(),
    ),
  ],
);

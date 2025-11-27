import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'core/firebase_service.dart';
import 'core/local_storage_service.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/register_screen.dart';
import 'features/auth/auth_service.dart';
import 'features/home/home_screen.dart';
import 'features/events/events_list_screen.dart';
import 'features/events/event_detail_screen.dart';
import 'features/events/create_event_screen.dart';
import 'features/events/event_model.dart';
import 'features/clubs/clubs_list_screen.dart';
import 'features/clubs/club_detail_screen.dart';
import 'features/clubs/club_model.dart';
import 'features/notices/notices_list_screen.dart';
import 'features/notices/notice_detail_screen.dart';
import 'features/notices/notice_model.dart';
import 'features/splash/splash_screen.dart';
import 'core/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorageService.initialize();
  await FirebaseService.initialize();
  runApp(const CampusConnectApp());
}

class CampusConnectApp extends StatelessWidget {
  const CampusConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthService())],
      child: Builder(
        builder: (context) {
          final authService = Provider.of<AuthService>(context, listen: false);
          return MaterialApp.router(
            title: 'Campus Connect',
            // debugShowMaterialGrid: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.system,
            routerConfig: _createRouter(authService),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter _createRouter(AuthService authService) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: authService,
    redirect: (context, state) {
      final isLoggedIn = authService.user != null;
      final isLoggingIn = state.uri.toString() == '/login';
      final isRegistering = state.uri.toString() == '/register';

      if (!isLoggedIn && !isLoggingIn && !isRegistering) {
        return '/login';
      }
      if (isLoggedIn && (isLoggingIn || isRegistering)) {
        return '/events';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return HomeScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/events',
            builder: (context, state) => const EventsListScreen(),
            routes: [
              GoRoute(
                path: 'create',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) => const CreateEventScreen(),
              ),
              GoRoute(
                path: ':id',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) {
                  final event = state.extra as Event;
                  return EventDetailScreen(event: event);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/clubs',
            builder: (context, state) => const ClubsListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) {
                  final club = state.extra as Club;
                  return ClubDetailScreen(club: club);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/notices',
            builder: (context, state) => const NoticesListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                parentNavigatorKey: _rootNavigatorKey,
                builder: (context, state) {
                  final notice = state.extra as Notice;
                  return NoticeDetailScreen(notice: notice);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

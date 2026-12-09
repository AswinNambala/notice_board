import 'package:go_router/go_router.dart';
import 'package:notice_board/features/notices/presentation/screens/notices_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [GoRoute(path: '/', name: 'notices', builder: (context, state) => const NoticesScreen())],
);

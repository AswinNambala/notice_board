import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/router/app_router.dart';
import 'package:notice_board/core/theme/app_theme.dart';
import 'package:notice_board/core/theme/theme_mode_provider.dart';
import 'package:notice_board/features/notices/data/datasources/connectivity_checker.dart';
import 'package:notice_board/features/notices/data/datasources/mock_notice_dio_adapter.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_board/features/notices/domain/providers/notice_domain_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final localStorage = SharedPrefsNoticeLocalStorage(prefs);
  final persistedOverrides = await localStorage.loadReadOverrides();

  final mockAdapter = MockNoticeDioAdapter(connectivityChecker: ConnectivityPlusChecker(), initialReadOverrides: persistedOverrides);
  final dio = Dio()..httpClientAdapter = mockAdapter;
  final repository = NoticeRepositoryImpl(dio: dio, localStorage: localStorage);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [noticeRepositoryProvider.overrideWithValue(repository), noticeDebugControlsProvider.overrideWithValue(mockAdapter)],
        child: const NoticeBoardApp(),
      ),
    ),
  );
}

class NoticeBoardApp extends ConsumerWidget {
  const NoticeBoardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => 'app_title'.tr(),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      localizationsDelegates: [...context.localizationDelegates, GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: appRouter,
    );
  }
}

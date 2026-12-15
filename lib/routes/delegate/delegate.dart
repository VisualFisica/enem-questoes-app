import './delegate_imports.dart';

class MyGoRouterDelegate {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.home.rpath,
    routes: <RouteBase>[
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: '/',
        redirect: (_, state) {
          print(state.fullPath);
          return AppRoutes.home.rpath;
        },
      ),
      GoRoute(
        path: AppRoutes.home.rpath,
        name: AppRoutes.home,
        pageBuilder: (_, state) {
          print(state.fullPath);
          return CustomFadeTransition(
            child: ChangeNotifierProvider<HomeController>(
              create: (context) => HomeController(),
              child: HomePage(),
            ),
          );
        },
        routes: <RouteBase>[
          GoRoute(
            path: '${AppRoutes.exam}/:year',
            name: AppRoutes.exam,
            pageBuilder: (_, state) {
              final year = state.pathParameters['year']!;
              print(state.fullPath);
              return CustomSlideTransition(
                from: SlideFrom.right,
                child: ChangeNotifierProvider<ExamController>(
                  create: (context) => ExamController(),
                  child: ExamPage(year: year),
                ),
              );
            },
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.questions,
                name: AppRoutes.questions,
                pageBuilder: (_, state) {
                  final year = state.pathParameters['year']!;
                  final discipline = state.uri.queryParameters['discipline'];
                  final initialOffset =
                      int.tryParse(state.uri.queryParameters['offset'] ?? '') ??
                          0;
                  print(state.fullPath);
                  return CustomSlideTransition(
                    from: SlideFrom.right,
                    child: ChangeNotifierProvider<QuestionsController>(
                      create: (context) =>
                          QuestionsController(initialOffset: initialOffset),
                      child: QuestionsPage(
                        year: year,
                        discipline: discipline,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:all_for_health/features/home/presentation/pages/export_page.dart';
import 'package:all_for_health/features/main_navigation/presentation/pages/main_page.dart';
import 'package:all_for_health/features/catalog/presentation/pages/catalog_page.dart';
import 'package:all_for_health/features/catalog/presentation/pages/save_catalog_page.dart';
import 'package:all_for_health/features/setting/presentation/pages/setting_page.dart';
import 'package:all_for_health/features/home/domain/entities/health_entity.dart';
import 'package:all_for_health/core/theme/app_health_category_ids.dart';

class AppRouter {
  static const String home = '/';
  static const String homeMenu = '/homeMenu';
  static const String diseases = AppHealthCategoryIds.diseases;
  static const String herbs = AppHealthCategoryIds.herbs;
  static const String products = AppHealthCategoryIds.products;
  static const String cooking = AppHealthCategoryIds.cooking;
  static const String microelements = AppHealthCategoryIds.microelements;
  static const String recipes = AppHealthCategoryIds.recipes;
  static const String homeDetails = '$homeMenu/homeDetails';
  static const String catalog = '/catalog';
  static const String saveCatalog = '$catalog/saveCatalog';
  static const String settings = '/settings';
}

final GoRouter router = GoRouter(
  initialLocation: AppRouter.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder:
          (
            BuildContext context,
            GoRouterState state,
            StatefulNavigationShell navigationShell,
          ) {
            return MainPage(navigationShell: navigationShell);
          },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRouter.home,
              builder: (context, state) => const HomePage(),
              routes: [
                GoRoute(
                  path: 'homeMenu',
                  builder: (context, state) {
                    final categoryTitle =
                        state.extra as String? ?? AppRouter.herbs;
                    return HomeMenuPage(categoryTitle: categoryTitle);
                  },
                  routes: [
                    GoRoute(
                      path: 'homeDetails',
                      builder: (context, state) {
                        final data = state.extra as HealthEntity;
                        return HomeDescriptionPage(healthEntity: data);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRouter.catalog,
              builder: (context, state) => const CatalogPage(),
              routes: [
                GoRoute(
                  path: 'saveCatalog',
                  builder: (context, state) {
                    final noteId = state.uri.queryParameters['noteId'];
                    return SaveCatalogPage(noteId: noteId);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRouter.settings,
              builder: (context, state) => const SettingPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

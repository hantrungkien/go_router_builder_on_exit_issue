import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_builder_on_exit_issue/page/details_1_page.dart';
import 'package:go_router_builder_on_exit_issue/page/details_2_page.dart';
import 'package:go_router_builder_on_exit_issue/page/home_page.dart';

part 'router.g.dart';

GlobalKey<NavigatorState> _key(String debugLabel) {
  return GlobalKey<NavigatorState>(debugLabel: debugLabel);
}

final rootNavigatorKey = _key('RootNavigator');

@TypedGoRoute<HomeRouteData>(path: '/')
class HomeRouteData extends GoRouteData with $HomeRouteData {
  const HomeRouteData();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage(
      key: state.pageKey,
      name: 'HomeRoute',
      child: const HomePage(),
    );
  }
}

@TypedGoRoute<Details1RouteData>(path: '/details_1')
class Details1RouteData extends GoRouteData with $Details1RouteData {
  const Details1RouteData({required this.$extra});

  final Details1PageExtra $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return Details1Page(extra: $extra);
  }
}

@TypedGoRoute<Details2RouteData>(path: '/details_2')
class Details2RouteData extends GoRouteData with $Details2RouteData {
  const Details2RouteData({required this.$extra});

  final Details2PageExtra $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return Details2Page(extra: $extra);
  }
}

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: "/",
  routes: $appRoutes,
);

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $homeRouteData,
  $details1RouteData,
  $details2RouteData,
];

RouteBase get $homeRouteData =>
    GoRouteData.$route(path: '/', factory: $HomeRouteData._fromState);

mixin $HomeRouteData on GoRouteData {
  static HomeRouteData _fromState(GoRouterState state) => const HomeRouteData();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $details1RouteData => GoRouteData.$route(
  path: '/details_1',
  factory: $Details1RouteData._fromState,
);

mixin $Details1RouteData on GoRouteData {
  static Details1RouteData _fromState(GoRouterState state) =>
      Details1RouteData($extra: state.extra as Details1PageExtra);

  Details1RouteData get _self => this as Details1RouteData;

  @override
  String get location => GoRouteData.$location('/details_1');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

RouteBase get $details2RouteData => GoRouteData.$route(
  path: '/details_2',
  factory: $Details2RouteData._fromState,
);

mixin $Details2RouteData on GoRouteData {
  static Details2RouteData _fromState(GoRouterState state) =>
      Details2RouteData($extra: state.extra as Details2PageExtra);

  Details2RouteData get _self => this as Details2RouteData;

  @override
  String get location => GoRouteData.$location('/details_2');

  @override
  void go(BuildContext context) => context.go(location, extra: _self.$extra);

  @override
  Future<T?> push<T>(BuildContext context) =>
      context.push<T>(location, extra: _self.$extra);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location, extra: _self.$extra);

  @override
  void replace(BuildContext context) =>
      context.replace(location, extra: _self.$extra);
}

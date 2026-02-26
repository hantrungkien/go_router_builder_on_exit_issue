import 'package:flutter/material.dart';
import 'package:go_router_builder_on_exit_issue/page/router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
    );
  }
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_builder_on_exit_issue/page/details_2_page.dart';
import 'package:go_router_builder_on_exit_issue/page/router.dart';

class Details1PageExtra {
  final String data;

  const Details1PageExtra({required this.data});
}

class Details1Page extends StatelessWidget {
  final Details1PageExtra extra;

  const Details1Page({super.key, required this.extra});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details 1 Page')),
      body: Center(
        child: Column(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                final result = await Details2RouteData(
                  $extra: Details2PageExtra(data: 'Test data 2'),
                ).push<String?>(context);
                if (!context.mounted) return;
                context.pop(result);
              },
              child: const Text('Go to Details 2 Page'),
            ),
          ],
        ),
      ),
    );
  }
}

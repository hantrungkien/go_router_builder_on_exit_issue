import 'package:flutter/material.dart';
import 'package:go_router_builder_on_exit_issue/page/details_1_page.dart';
import 'package:go_router_builder_on_exit_issue/page/router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Center(
        child: Column(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                final result = await Details1RouteData(
                  $extra: Details1PageExtra(data: 'Test data 1'),
                ).push<String?>(context);
                if (!context.mounted) return;
                setState(() {
                  _result = result;
                });
              },
              child: const Text('Go to Details 1 Page'),
            ),
            if (_result != null) ...[
              const SizedBox(height: 12),
              Text('Result: $_result'),
            ],
          ],
        ),
      ),
    );
  }
}

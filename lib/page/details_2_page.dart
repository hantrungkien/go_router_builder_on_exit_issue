import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Details2PageExtra {
  final String data;

  const Details2PageExtra({required this.data});
}

class Details2Page extends StatelessWidget {
  final Details2PageExtra extra;

  const Details2Page({super.key, required this.extra});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Details 2 Page')),
      body: Center(
        child: Column(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                context.pop(
                  "Result from Details2Page with extra: ${extra.data}",
                );
              },
              child: const Text('Go back to Home with result'),
            ),
          ],
        ),
      ),
    );
  }
}

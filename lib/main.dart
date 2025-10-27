import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_router.dart';
import 'features/core/presentation/app_theme.dart';

void main() {
  runApp(MyCommunityApp());
}

class MyCommunityApp extends StatelessWidget {
  MyCommunityApp({Key? key}) : super(key: key);

  // Use the router we created
  final GoRouter _router = AppRouter.router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MyCommunityApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(),
      routerConfig: _router,
    );
  }
}

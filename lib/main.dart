import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_router.dart';
import 'features/core/presentation/app_theme.dart';

void main() {
  runApp(const MyCommunityApp());
}

class MyCommunityApp extends StatelessWidget {
  const MyCommunityApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MyCommunityApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(),
      routerConfig: AppRouter.router, // ✅ Use AppRouter.router directly
    );
  }
}

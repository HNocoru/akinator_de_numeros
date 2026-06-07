import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';

import 'features/game/presentation/pages/game_page.dart';
import 'features/game/presentation/viewmodels/game_viewmodel.dart';

void main() {
  runApp(const NumberAIApp());
}

class NumberAIApp extends StatelessWidget {
  const NumberAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameViewModel(),

      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'NumberAI',

        theme: AppTheme.light,

        home: const GamePage(),
      ),
    );
  }
}
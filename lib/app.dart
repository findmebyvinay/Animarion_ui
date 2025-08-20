import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc.dart';
import 'package:game_demo_app/features/game/screen/game_screen.dart';

class GameApp extends StatelessWidget {
  const GameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GameBloc(),
      child: MaterialApp(
        title: 'Interactive Game UI',
        home: GameScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

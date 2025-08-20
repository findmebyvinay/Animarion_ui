import 'package:flutter/material.dart';
import 'package:game_demo_app/core/models/game_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc_state.dart';

abstract class GameUiComponent extends StatelessWidget {
  const GameUiComponent({super.key});

  Widget buildContent(BuildContext context,GameState state);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc,GameBlocState>(
      builder: (context,state){
        GameState gameState;

        if(state is GameLoading){
          gameState=state.gameState;
        }
        else if(state is GameOver){
          gameState=state.gameState;
        }
        else if(state is GamePausedState){
          gameState=state.gameState;
        }
        else{
          gameState= const GameState();
        }
        return buildContent(context, gameState);
      });
  }
}
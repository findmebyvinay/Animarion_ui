import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/game/bloc/game_bloc.dart';

extension GameContextExtensions on BuildContext {
  GameBloc get gameBloc => read<GameBloc>();
  
  void executeGameAction(dynamic action) {
    gameBloc.executeAction(action);
  }
}
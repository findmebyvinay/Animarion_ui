import 'package:equatable/equatable.dart';
import 'package:game_demo_app/core/models/game_state.dart';

abstract class GameBlocState extends Equatable{
  const GameBlocState();

  @override
  List<Object> get props=>[];
}

class GameInitial extends GameBlocState{

}
class GameLoading extends GameBlocState{
final GameState gameState;
const GameLoading(this.gameState);

@override
List<Object> get props=>[gameState];
}


class GameOver extends GameBlocState{
  final GameState gameState;
  const GameOver(this.gameState);
@override
List<Object> get props=>[gameState];
}

class GamePausedState extends GameBlocState{
  final GameState gameState;
  const GamePausedState(this.gameState);
  @override
List<Object> get props=>[gameState];
}

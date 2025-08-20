import 'package:equatable/equatable.dart';
import 'package:game_demo_app/core/models/game_action.dart';

abstract class GameEvent extends Equatable{
  const GameEvent();
  @override
  List<Object> get props=>[];
}
class GameStarted extends GameEvent{

}
class GameActionExecuted extends GameEvent{
  final GameAction action;
  const GameActionExecuted(this.action);

  @override
  List<Object>get props=> [action];
}

class ScoreAdded extends GameEvent{
 final String actionType;
 const ScoreAdded(this.actionType);

 @override
 List<Object> get props=>[actionType];

}

class LifeGained extends GameEvent{

}

class LifeLost extends GameEvent{

}
class GamePaused extends GameEvent{

}
class GameResumed extends GameEvent{

}
class GameTogglePause extends GameEvent{

}

class GameReset extends GameEvent{
  
}
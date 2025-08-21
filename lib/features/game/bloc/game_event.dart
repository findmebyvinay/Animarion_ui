import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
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

class StartPlaying extends GameEvent{
  final Size screenSize;
  const StartPlaying(this.screenSize);

  @override
  List<Object> get props=>[screenSize];
}
class StopPlaying extends GameEvent{}
class GameObjectTapped extends GameEvent{
  final String objectId;
  const GameObjectTapped(this.objectId);
  @override
  List<Object> get props=>[objectId];
}
class GameTick extends GameEvent{
  final double deltaTime;
  const GameTick(this.deltaTime);
  @override
  List<Object>get props=>[deltaTime];
}

class SpawnGameObject extends GameEvent{
  final Size screenSize;
  const SpawnGameObject(this.screenSize);
  @override
  List<Object>get props=>[screenSize];
}
class ScreenTapped extends GameEvent{
  final Offset position;
  const ScreenTapped(this.position);
  @override
  List<Object>get props=>[position];
}

class ScoreAdded extends GameEvent{
 final String actionType;
 const ScoreAdded(this.actionType);

 @override
 List<Object> get props=>[actionType];

}

class LifeGained extends GameEvent{}
class LifeLost extends GameEvent{}
class GamePaused extends GameEvent{}
class GameResumed extends GameEvent{}
class GameTogglePause extends GameEvent{}
class GameReset extends GameEvent{}
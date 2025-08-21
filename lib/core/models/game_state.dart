import 'package:equatable/equatable.dart';
import 'package:game_demo_app/core/models/game_object.dart';

class GameState extends Equatable{
final int score;
final int lives;
final int level;
final bool isGameOver;
final bool isPaused;
final List<GameObject> gameObjects;
final int  combo;
final double timeRemaining;
final bool isPlaying;
final int targetsHit;
final int totalTargets;

const GameState({
  this.score=0,
  this.lives=3,
  this.level=1,
  this.isGameOver=false,
  this.isPaused=false,
  this.gameObjects= const [], 
  this.combo=0, 
  this.timeRemaining= 30.0, 
  this.isPlaying=false, 
  this.targetsHit=0, 
  this.totalTargets=0,
});

GameState copyWith({
  int? score,
  int? lives,
  int? level,
  bool? isGameOver,
  bool? isPaused,
  List<GameObject>? gameObjects,
  int? combo,
  double? timeRemaining,
  bool? isPlaying,
  int? targetsHit,
  int? totalTargets,
}){
  return GameState(
    score: score ?? this.score,
    lives: lives ?? this.lives,
    level: level ?? this.level,
    isGameOver: isGameOver ?? this.isGameOver,
    isPaused: isPaused ?? this.isPaused,
    gameObjects: gameObjects ?? this.gameObjects,
    combo: combo ?? this.combo,
    timeRemaining: timeRemaining ?? this.timeRemaining,
    isPlaying: isPlaying ?? this.isPlaying,
    targetsHit: targetsHit ?? this.targetsHit,
    totalTargets: totalTargets ?? this.totalTargets
  );
}

@override
List<Object> get props=>[
  score,
  lives,
  level,
  isGameOver,
  isPaused,
  gameObjects,
  combo,
  timeRemaining,
  isPlaying,
  targetsHit,
  totalTargets,
];
}
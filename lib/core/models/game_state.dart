import 'package:equatable/equatable.dart';

class GameState extends Equatable{
final int score;
final int lives;
final int level;
final bool isGameOver;
final bool isPaused;


const GameState({
  this.score=0,
  this.lives=3,
  this.level=1,
  this.isGameOver=false,
  this.isPaused=false,
});

GameState copyWith({
  int? score,
  int? lives,
  int? level,
  bool? isGameOver,
  bool? isPaused,
}){
  return GameState(
    score: score ?? this.score,
    lives: lives ?? this.lives,
    level: level ?? this.level,
    isGameOver: isGameOver ?? this.isGameOver,
    isPaused: isPaused ?? this.isPaused,
  );
}

@override
List<Object> get props=>[
  score,
  lives,
  level,
  isGameOver,
  isPaused,
];
}
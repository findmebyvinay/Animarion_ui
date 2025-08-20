import 'package:bloc/bloc.dart';
import 'package:game_demo_app/core/interfaces/game_state_manager_interface.dart';
import 'package:game_demo_app/core/interfaces/life_manager_interface.dart';
import 'package:game_demo_app/core/interfaces/score_manager_interface.dart';
import 'package:game_demo_app/core/models/game_action.dart';
import 'package:game_demo_app/core/models/game_state.dart';
import 'package:game_demo_app/core/services/haptic_service.dart';
import 'package:game_demo_app/core/services/score_calculator.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc_state.dart';
import 'package:game_demo_app/features/game/bloc/game_event.dart';

class GameBloc extends Bloc<GameEvent,GameBlocState> implements ScoreManagerInterface,LifeManagerInterface,GameStateManagerInterface
 {
GameState _currentGameState = const GameState();
GameBloc():super(GameInitial()){
  on<GameStarted>(_onGameStarted);
  on<GameActionExecuted> (_onGameActionExecuted);
  on<ScoreAdded>(_onScoreAdded);
  on<LifeGained>(_onLifeGained);
  on<LifeLost>(_onLifeLost);
  on<GamePaused>(_onGamePaused);
  on<GameResumed>(_onGameResumed);
  on<GameTogglePause>(_onGameTogglePause);
  on<GameReset>(_onGameReset);

  add(GameStarted());
}
void _onGameStarted(GameStarted event,Emitter<GameBlocState>emit){
  _currentGameState= const GameState();
  emit(GameLoading(_currentGameState));
}

void _onGameActionExecuted(GameActionExecuted event, Emitter<GameBlocState> emit){
  if(_currentGameState.isGameOver || _currentGameState.isPaused)return;
  final action= event.action;

  if(action is ScoreAction){
    add(ScoreAdded(action.actionType));
  }
  else if(action is LifeAction){
    if(action.change>0){
      add(LifeGained());
    }
    else{
      add(LifeLost());
    }
  }
  else if(action is PauseAction){
    add(GameTogglePause());
  }
  HapticService.lightImpapct();
}

void _onScoreAdded(ScoreAdded event, Emitter<GameBlocState>emit){
  if(_currentGameState.isGameOver || _currentGameState.isPaused) return;

  int points= ScoreCalculator.calculatePoints(_currentGameState.level, event.actionType);
  int newScore= _currentGameState.score +points;

  int newLevel= _currentGameState.level;
  if(newScore >=ScoreCalculator.calculateLevelUpThreshold(_currentGameState.level)){
    newLevel= _currentGameState.level +1;
  }
  _currentGameState= _currentGameState.copyWith(
    score: newScore,
    level: newLevel,
  );
  emit(GameLoading(_currentGameState));
}
void _onLifeGained(LifeGained event, Emitter<GameBlocState>emit){
  if(_currentGameState.isGameOver) return;
  _currentGameState= _currentGameState.copyWith(
    lives: _currentGameState.level+1
  );
  emit(GameLoading(_currentGameState));
}

void _onLifeLost(LifeLost event, Emitter<GameBlocState> emit){
  if(_currentGameState.isGameOver) return;
  int newLives= _currentGameState.lives -1;
  bool gameOver= newLives <= 0;
  _currentGameState=_currentGameState.copyWith(
    level: newLives,
    isGameOver: gameOver,
  );
  if(gameOver){
    HapticService.heavyImpact();
    emit(GameOver(_currentGameState));
  }
  else{
    emit(GameLoading(_currentGameState));
  }
}
void _onGamePaused(GamePaused event,Emitter<GameBlocState> emit){
  if(!_currentGameState.isGameOver){
    _currentGameState=_currentGameState.copyWith(
      isPaused: true,
    );
    emit(GamePausedState(_currentGameState));
  }
}
void _onGameResumed(GameResumed event,Emitter<GameBlocState> emit){
  _currentGameState=_currentGameState.copyWith(
    isPaused: false,
  );
  emit(GamePausedState(_currentGameState));
}
void _onGameTogglePause(GameTogglePause event,Emitter<GameBlocState>emit){
  if(_currentGameState.isPaused){
    add(GameResumed());
  }
  else{
    add(GamePaused());
  }
}
void _onGameReset(GameReset event, Emitter<GameBlocState> emit){
  add(GameStarted());
}
// Interface implementations
  @override
  void addScore(String actionType) {
    add(ScoreAdded(actionType));
  }

  @override
  int getCurrentScore() => _currentGameState.score;

  @override
  void addLife() {
    add(LifeGained());
  }

  @override
  void losesLife() {
    add(LifeLost());
  }

  @override
  int getCurrentLives() => _currentGameState.lives;

  @override
  void pauseGame() {
    add(GamePaused());
  }

  @override
  void resumeGame() {
    add(GameResumed());
  }

  @override
  void resetGame() {
    add(GameReset());
  }

  @override
  bool isGamePaused() => _currentGameState.isPaused;

  // Helper method for executing actions
  void executeAction(GameAction action) {
    add(GameActionExecuted(action));
  }
}
import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:flutter/animation.dart';
import 'package:game_demo_app/core/interfaces/game_state_manager_interface.dart';
import 'package:game_demo_app/core/interfaces/life_manager_interface.dart';
import 'package:game_demo_app/core/interfaces/score_manager_interface.dart';
import 'package:game_demo_app/core/models/game_action.dart';
import 'package:game_demo_app/core/models/game_object.dart';
import 'package:game_demo_app/core/models/game_state.dart';
import 'package:game_demo_app/core/services/game_object_factory.dart';
import 'package:game_demo_app/core/services/haptic_service.dart';
import 'package:game_demo_app/core/services/score_calculator.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc_state.dart';
import 'package:game_demo_app/features/game/bloc/game_event.dart';

class GameBloc extends Bloc<GameEvent,GameBlocState> implements ScoreManagerInterface,LifeManagerInterface,GameStateManagerInterface
 {
GameState _currentGameState = const GameState();
Timer? _gameTimer;
Timer? _spawnTimer;
Stopwatch _stopwatch= Stopwatch();
final Random _random= Random();
Size? _screenSize;

GameBloc():super(GameInitial()){
  on<GameStarted>(_onGameStarted);
  on<StartPlaying>(_onStartPlaying);
  on<StopPlaying>(_onStopPlaying);
  on<GameObjectTapped>(_onGameObjectTapped);
  on<GameActionExecuted> (_onGameActionExecuted);
  on<SpawnGameObject>(_onSpawnGameObject);
  on<GameTick>(_onGameTick);
  on<ScreenTapped>(_onScreenTapped);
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
void _onStartPlaying(StartPlaying event,Emitter<GameBlocState> emit){
  _screenSize= event.screenSize;
  _currentGameState=_currentGameState.copyWith(
    isPlaying: true,
    timeRemaining: 30.0,
    gameObjects: [],
    combo: 0,
    targetsHit: 0,
    totalTargets: 0,
  );
  Size screenSize= const Size(400, 800);
  List<GameObject> initialObjects=[];

  // Spawn a mix of initial objects for variety
    initialObjects.add(GameObjectFactory.createTarget(_screenSize!, _currentGameState.level));
    _currentGameState = _currentGameState.copyWith(totalTargets: _currentGameState.totalTargets + 1);
    initialObjects.add(GameObjectFactory.createObstacle(_screenSize!, _currentGameState.level));
    initialObjects.add(GameObjectFactory.createBonus(_screenSize!, _currentGameState.level));
    if (_random.nextDouble() < 0.3) {
      initialObjects.add(GameObjectFactory.createPowerup(_screenSize!));
    }
    
    _currentGameState = _currentGameState.copyWith(gameObjects: initialObjects);
    
    _startGameTimers();
    emit(GameLoading(_currentGameState));
}

void _onStopPlaying(StopPlaying event,Emitter<GameBlocState> emit){
  _stopGameTimers();
  _currentGameState=_currentGameState.copyWith(
    isPlaying: false,
    gameObjects: [],
  );

  emit(GameLoading(_currentGameState));

}

Future<void> _onGameObjectTapped(GameObjectTapped event, Emitter<GameBlocState> emit)async{
if(!_currentGameState.isPlaying || _currentGameState.isPaused) return;

GameObject? tappedObject;
List<GameObject> updatedObjects= [];
for(GameObject obj in _currentGameState.gameObjects){
  if(obj.id== event.objectId && obj.isActive){
    tappedObject= obj;
    updatedObjects.add(obj.copyWith(
      isActive: false
    ));
  }
  else{
    updatedObjects.add(obj);
  }
}
if(tappedObject!=null){
_handleObjectTapped(tappedObject);

 _currentGameState= _currentGameState.copyWith(
      gameObjects:updatedObjects
    );
    emit(GameLoading(_currentGameState));
    await Future.delayed(Duration(milliseconds: 200));
  if(!isClosed && !_currentGameState.isGameOver){
   _currentGameState=_currentGameState.copyWith(
    gameObjects: _currentGameState.gameObjects.where(
      (obj)=> obj.isActive
    ).toList()
   );
   emit(GameLoading(_currentGameState));
  }
_currentGameState= _currentGameState.copyWith(
  gameObjects: updatedObjects
);
emit(GameLoading(_currentGameState));
}
}

void _handleObjectTapped(GameObject object){
  switch (object.type){
    case GameObjectType.target:
     _handleTargetHit(object);
    HapticService.lightImpapct();
    break;
    case GameObjectType.obstacle:
     _handleObstacleHit(object);
     HapticService.heavyImpact();
     break;
    case GameObjectType.bonus:
    _handleBonusHit(object);
    HapticService.lightImpapct();
    break;
    case GameObjectType.powerup:
     _handlePowerUpHit(object);
     HapticService.selectionClick();
     break;

  }
}

void _handleTargetHit(GameObject target){
  int comboBonus= (_currentGameState.combo *10);
  int totalPoints= target.points +comboBonus;

  _currentGameState= _currentGameState.copyWith(
    score: _currentGameState.score + totalPoints,
    combo:  _currentGameState.combo +1,
    targetsHit: _currentGameState.targetsHit +1,
  );
    _checkLevelUp();
}

void _handleObstacleHit(GameObject obstacle){
  _currentGameState= _currentGameState.copyWith(
    score: _currentGameState.score + obstacle.points,
    level: _currentGameState.lives -1,
    combo: 0,
  );
  if(_currentGameState.lives <= 0){
    _endGame();
  }
}
void _handleBonusHit(GameObject bonus){
  _currentGameState=_currentGameState.copyWith(
    score: _currentGameState.score + bonus.points,
    combo: _currentGameState.combo *2
  );
  _checkLevelUp();
}
void _handlePowerUpHit(GameObject powerUp){
  _currentGameState=_currentGameState.copyWith(
    lives: _currentGameState.lives +1,
    timeRemaining: _currentGameState.timeRemaining +10.0
  );
}
void _onGameTick(GameTick event,Emitter<GameBlocState> emit){
  if(_currentGameState.isPlaying || _currentGameState.isPaused) return;
  double newTime= _currentGameState.timeRemaining- event.deltaTime;
  if(newTime <= 0){
    _endGame();
    emit(GameOver(_currentGameState));
    return;
  }
List<GameObject> updatedObjects= _currentGameState.gameObjects.map(
  (obj)=>_moveObject(obj, event.deltaTime)
).where(
  (obj)=> _isObjectInBounds(obj),
).toList();

_currentGameState=_currentGameState.copyWith(
  timeRemaining: newTime,
  gameObjects: updatedObjects,
);
emit(GameLoading(_currentGameState));
}
GameObject _moveObject(GameObject object,double deltaTime){
  double dx= ((_random.nextDouble()-0.5)*50*deltaTime);
  double dy=object.speed *60 * deltaTime;

  return object.copyWith(
    position: Offset(
      object.position.dx+ dx,
       object.position.dy + dy)
  );
}
bool _isObjectInBounds(GameObject object){
  return object.position.dy <800;
}
void _onSpawnGameObject(SpawnGameObject event,Emitter<GameBlocState> emit){
if(!_currentGameState.isPlaying|| _currentGameState.isPaused) return;
List<GameObject> newObjects= List.from(_currentGameState.gameObjects);
double spawnChance= _random.nextDouble();

if(spawnChance<0.6){
  newObjects.add(GameObjectFactory.createTarget(event.screenSize, _currentGameState.level));
  _currentGameState=_currentGameState.copyWith(
    totalTargets: _currentGameState.totalTargets +1
  );
}
else if(spawnChance<0.8){
  newObjects.add(GameObjectFactory.createObstacle(event.screenSize, _currentGameState.level));
}
else if(spawnChance<0.95){
  newObjects.add(GameObjectFactory.createBonus(event.screenSize,_currentGameState.level));
}
else{
  newObjects.add(GameObjectFactory.createPowerup(event.screenSize));
}

_currentGameState= _currentGameState.copyWith(
  gameObjects: newObjects
);
emit(GameLoading(_currentGameState));
}
void _onScreenTapped(ScreenTapped event, Emitter<GameBlocState> emit){
  if(!_currentGameState.isPlaying)return;

  bool hitSomething = false;
  for(GameObject obj in _currentGameState.gameObjects ){
    double distance= (obj.position - event.position).distance;
    if(distance<= obj.size /2 && obj.isActive){
      hitSomething=true;
      break;
    }
  }
  if(!hitSomething){
    _currentGameState= _currentGameState.copyWith(
      combo: max(0, _currentGameState.combo-1),
    );
    emit(GameLoading(_currentGameState));
  }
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
  _currentGameState=_currentGameState.copyWith(
    score: _currentGameState.score+points,
  );
  _checkLevelUp();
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
    _gameTimer?.cancel();
    _spawnTimer?.cancel();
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
  if(_currentGameState.isPlaying){
    _startGameTimers();
  }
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
  _stopGameTimers();
  add(GameStarted());
}

void _checkLevelUp(){
   int threshold= ScoreCalculator.calculateLevelUpThreshold(_currentGameState.level);
   if(_currentGameState.score >= threshold){
    _currentGameState= _currentGameState.copyWith(
      level: _currentGameState.level +1
    );
   }
}

void _startGameTimers(){
  _gameTimer?.cancel();
  _spawnTimer?.cancel();
       const double fixedDelta=1.0/60.0;
           _gameTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      add(GameTick(fixedDelta));
    });

    // Spawn timer
    int spawnInterval = max(500, 2000 - (_currentGameState.level * 100));
    _spawnTimer = Timer.periodic(Duration(milliseconds: spawnInterval), (timer) {
      if (_screenSize != null) {
        add(SpawnGameObject(_screenSize!));
      }
    });
}
void _stopGameTimers(){
  _gameTimer?.cancel();
  _spawnTimer?.cancel();
}
void _endGame(){
  _stopGameTimers();
  _currentGameState= _currentGameState.copyWith(
    isGameOver: true,
    isPlaying: false,
  );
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
  void startPlaying (Size screenSize)=> add(StartPlaying(screenSize));
  void stopPlaying()=> add(StopPlaying());
  void tapObject(String objectId)=> add(GameObjectTapped(objectId));
  void tapScreen(Offset position)=> add(ScreenTapped(position));

  @override
  Future<void>close(){
    _stopGameTimers();
    return super.close();
  }
}


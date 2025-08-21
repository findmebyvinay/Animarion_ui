

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:game_demo_app/core/models/game_object.dart';

class GameObjectFactory {
  static final Random _random= Random();

  static GameObject createTarget(Size screenSize, int level){
    return GameObject(
      id: 'target_${DateTime.now().microsecondsSinceEpoch}', 
      type: GameObjectType.target, 
      position: _getRandomPosition(screenSize),
      size: max(30.0, 60.0-(level*2)), 
      color:Colors.green,
      points: 100 * level,
      speed: 0.5 + (level*0.1) 
      );
  }

  static GameObject createObstacle(Size screenSize, int level){
    return GameObject(
      id: 'obstacle_${DateTime.now().microsecondsSinceEpoch}', 
      type: GameObjectType.obstacle, 
      position: _getRandomPosition(screenSize),
      size: 40.0 + (level*2), 
      color:Colors.red,
      points: -50,
      speed: 0.3 + (level *0.05)
       );
  }
  static GameObject createBonus(Size screenSize, int level){
    return GameObject(
      id: 'bonus_${DateTime.now().millisecondsSinceEpoch}', 
      type: GameObjectType.bonus, 
      position: _getRandomPosition(screenSize),
      size: 35.0, 
      color: Colors.amber,
      points: 250 * level,
      speed: 0.8 + (level * 0.1)
      );
  }
  static GameObject createPowerup(Size screenSize){
    return GameObject(
      id: 'powerup_${DateTime.now().millisecondsSinceEpoch}', 
      type: GameObjectType.powerup, 
      position: _getRandomPosition(screenSize),
      size: 45.0, 
      color: Colors.purple,
      points: 0,
      speed: 0.6
      );
  }

  static Offset _getRandomPosition(Size screenSize){
    double xMargin= 50.0;
    double yStart= -(_random.nextDouble()*100 +50);
    return Offset(
      xMargin + _random.nextDouble()* (screenSize.width - xMargin*2),
      yStart,
      );
  }
}
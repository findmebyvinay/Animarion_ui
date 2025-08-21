import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';


enum GameObjectType{ target, obstacle,bonus,powerup}

class GameObject extends Equatable {
  final String id;
  final GameObjectType type;
  final Offset position;
  final double size;
  final Color color;
  final int points;
  final bool isActive;
  final double speed;

  const GameObject({
    required this.id,
    required this.type,
    required this.position,
    this.size=50,
    required this.color,
    this.points=100,
    this.isActive=true,
    this.speed=1.0,
  });

  GameObject copyWith({
    String? id,
    GameObjectType? type,
    Offset? position,
    double? size,
    Color? color,
    int? points,
    bool? isActive,
    double? speed,
  }){
    return GameObject(
      id: id ?? this.id, 
      type: type ?? this.type, 
      position: position ?? this.position,
      size: size ?? this.size, 
      color: color ?? this.color,
      points: points ?? this.points,
      isActive: isActive ?? this.isActive,
      speed: speed ?? this.speed,
      );
  }

  @override
  List<Object> get props=>[
    id,
    type,
    position,
    size,
    color,
    points,
    isActive,
    speed
  ];
}
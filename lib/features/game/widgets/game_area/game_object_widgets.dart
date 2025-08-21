import 'package:flutter/material.dart';
import 'package:game_demo_app/core/models/game_object.dart';

class GameObjectWidgets extends StatefulWidget {
  final GameObject gameObject;
  final VoidCallback onTap;
  const GameObjectWidgets({super.key, required this.gameObject, required this.onTap});

  @override
  State<GameObjectWidgets> createState() => _GameObjectWidgetsState();
}

class _GameObjectWidgetsState extends State<GameObjectWidgets> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    _animationController= AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200)
      );
    super.initState();
    _scaleAnimation= Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController,
       curve: Curves.elasticOut)
    );
    _opacityAnimation= Tween<double>(begin: 1.0,end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut)
    );
    _animationController.forward();
  }

  @override
  void didUpdateWidget (GameObjectWidgets oldWidget) {
    super.didUpdateWidget(oldWidget);
    if(oldWidget.gameObject.isActive && !widget.gameObject.isActive){
      _animationController.reverse();
    }
    
  }
  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.gameObject.position.dx- widget.gameObject.size/2,
      right: widget.gameObject.position.dy- widget.gameObject.size/2,
      child:AnimatedBuilder(
        animation: _animationController, 
        builder:(context,child){
          return Transform.scale(
          scale: widget.gameObject.isActive ? _scaleAnimation.value: _scaleAnimation.value *0.5,
          child: Opacity(
          opacity:widget.gameObject.isActive ? 1.0 : _opacityAnimation.value,
          child: GestureDetector(
            onTap: widget.gameObject.isActive? widget.onTap:null,
            child: Container(
              width: widget.gameObject.size,
              height: widget.gameObject.size,
              decoration: BoxDecoration(
                color: widget.gameObject.color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: widget.gameObject.color.withValues(alpha: 0.5),
                    blurRadius: 10,
                    spreadRadius: 2
                  )
                ]
              ),
              child:_buildObjectContent() ,
            ),
          ),
           ),
          );
        } 
        ) );
  }

  Widget _buildObjectContent(){
    IconData icon;
    switch(widget.gameObject.type){
      case GameObjectType.target:
      icon= Icons.gps_fixed;
      break;

      case GameObjectType.obstacle:
      icon= Icons.close;
      break;
      
      case GameObjectType.bonus:
      icon=Icons.star;
      break;

      case GameObjectType.powerup:
      icon=Icons.flash_on;
      break;
    }
    return Center(
    child: Icon(icon,
    color: Colors.white,
    size: widget.gameObject.size *0.6,
    ),
    );
  }
}
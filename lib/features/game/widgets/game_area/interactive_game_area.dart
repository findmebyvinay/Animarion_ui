import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:game_demo_app/core/models/game_state.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc.dart';
import 'package:game_demo_app/features/game/widgets/base/game_ui_component.dart';
import 'package:game_demo_app/features/game/widgets/display/level_display.dart';
import 'package:game_demo_app/features/game/widgets/display/lives_display.dart';
import 'package:game_demo_app/features/game/widgets/display/score_display.dart';
import 'package:game_demo_app/features/game/widgets/game_area/game_object_widgets.dart';

class InteractiveGameArea extends GameUiComponent{

const InteractiveGameArea({super.key});

@override
Widget buildContent(BuildContext context, GameState state){
  if(!state.isPlaying){
    return _buildStartScreen(context, state);
  }

  return GestureDetector(
    onTapDown: (details) {
      context.read<GameBloc>().tapScreen(details.localPosition);
    },
    child: Stack(
      children: [
        ...state.gameObjects.map(
          (obj)=>GameObjectWidgets(
            gameObject: obj, 
            onTap: ()=> context.read<GameBloc>().tapObject(obj.id)),
        ),
        _builGameUI(context, state),
      ],
    ),
  );
}

Widget _buildStartScreen(BuildContext context,GameState state){
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.games,size: 100, color: Colors.white.withValues(alpha: 0.8),),
        const SizedBox(height: 20,),
        Text('TAP TARGET GAME',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        ),
        const SizedBox(height: 10,),
        Text('Tap green targets, avoid red obstacles!',
        style: TextStyle(
          fontSize: 16,
          color: Colors.white70
        ),),
        const SizedBox(height: 30,),
         
         ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: EdgeInsets.symmetric(horizontal: 40,vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(25),
            )
          ),
          onPressed: (){
            final screenSize= MediaQuery.of(context).size;
            context.read<GameBloc>().startPlaying(screenSize);
          }, child: Text('START PLAYING',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
          )
          ),
      ],
    ),
  );
}

Widget _builGameUI(BuildContext context,GameState state){
return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const ScoreDisplay(),
                  Row(
                    children: const [
                      LevelDisplay(),
                      SizedBox(width: 12),
                      LivesDisplay(),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.timer, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          '${state.timeRemaining.toInt()}s',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      if (state.combo > 0)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            'COMBO x${state.combo}',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      SizedBox(width: 8),
                      IconButton(
                        icon: Icon(Icons.pause, color: Colors.white, size: 28),
                        onPressed: () {
                          context.read<GameBloc>().pauseGame();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
}
}
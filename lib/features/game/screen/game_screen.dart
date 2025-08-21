import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:game_demo_app/core/models/game_state.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc.dart';
import 'package:game_demo_app/features/game/bloc/game_bloc_state.dart';
import 'package:game_demo_app/features/game/widgets/button/animated_action_button.dart';
import 'package:game_demo_app/features/game/widgets/display/level_display.dart';
import 'package:game_demo_app/features/game/widgets/display/lives_display.dart';
import 'package:game_demo_app/features/game/widgets/display/score_display.dart';
import 'package:game_demo_app/features/game/widgets/game_area/interactive_game_area.dart';
import '../../../core/models/game_action.dart';
import '../widgets/overlays/game_over_overlay.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GameBloc, GameBlocState>(
        builder: (context, state) {
          GameState gameState;

          if(state is GameLoading){
            gameState=state.gameState;
          }
          else if(state is GameOver){
            gameState= state.gameState;
          }
          else if(state is GamePausedState){
            gameState=state.gameState;
          }
          else{
            gameState=const GameState();
          }
          return Stack(
            children: [
              // Background gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                     Colors.blue.shade900,
                      Colors.indigo.shade800,
                      Colors.black,
                    ],
                  ),
                ),
              ),
              if(gameState.isPlaying)
              InteractiveGameArea()
              else
              _buildMenuInterface(context, gameState),
           
              // Game over overlay
              const GameOverOverlay(),
              if(gameState.isPaused && gameState.isPlaying)
              _buildPauseOverlay(context),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMenuInterface(BuildContext context, GameState state){
      return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Top status bar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const ScoreDisplay(),
                          Row(
                            children: const [
                              LivesDisplay(),
                              SizedBox(width: 12),
                              LevelDisplay(),
                            ],
                          ),
                        ],
                      ),

                      Expanded(
                        child: InteractiveGameArea()),
                      if(!state.isPlaying)...[
                       const Text('PRACTICE ACTIONS',
                       style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                       ),
                       ),
                       const SizedBox(height: 20,),
                        GridView.count(
                        shrinkWrap: true,
                        crossAxisCount: 4,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        children: const [
                          AnimatedActionButton(
                            action: ScoreAction('enemy_kill'),
                            icon: Icons.flash_on,
                            color: Colors.green,
                            label: 'Add Score',
                          ),
                          AnimatedActionButton(
                            action: LifeAction(1),
                            icon: Icons.add,
                            color: Colors.blue,
                            label: 'Gain Life',
                          ),
                          AnimatedActionButton(
                            action: LifeAction(-1),
                            icon: Icons.remove,
                            color: Colors.red,
                            label: 'Lose Life',
                          ),
                          AnimatedActionButton(
                            action: PauseAction(),
                            icon: Icons.pause,
                            color: Colors.purple,
                            label: 'Pause/Resume',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20,)
                      ],
                    ],
                  ),
                ),
              );

  }

  Widget _buildPauseOverlay(BuildContext context){
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.8)
      ),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(32),
          margin: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Column(
            mainAxisSize:MainAxisSize.min, 
            children: [
              Icon(Icons.pause_circle_filled,
              size: 60,
              color: Colors.purple,
              ),
              const SizedBox(height: 16,),
              Text('GAME PAUSED',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
              ),
              const SizedBox(height: 20,),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: (){{
                      context.read<GameBloc>().resetGame();
                    }}, child: Text('RESUME',style: TextStyle(color: Colors.white),)),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red
                      ),
                      onPressed: (){
                      context.read<GameBloc>().stopPlaying();
                    }, child: Text('QUIT',style: TextStyle(color: Colors.white),))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:game_demo_app/features/game/widgets/button/animated_action_button.dart';
import 'package:game_demo_app/features/game/widgets/display/level_display.dart';
import 'package:game_demo_app/features/game/widgets/display/lives_display.dart';
import 'package:game_demo_app/features/game/widgets/display/score_display.dart';
import '../../../core/models/game_action.dart';
import '../widgets/overlays/game_over_overlay.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.purple.shade900,
                  Colors.black,
                  Colors.blue.shade900,
                ],
              ),
            ),
          ),
          
          // Main game UI
          SafeArea(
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
                  
                  const Spacer(),
                  
                  // Action buttons grid
                  const Text(
                    'GAME ACTIONS',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: const [
                      AnimatedActionButton(
                        action: ScoreAction('enemy_kill'),
                        icon: Icons.flash_on,
                        color: Colors.green,
                        label: 'Kill Enemy',
                      ),
                      AnimatedActionButton(
                        action: ScoreAction('bonus_pickup'),
                        icon: Icons.star,
                        color: Colors.amber,
                        label: 'Bonus',
                      ),
                      AnimatedActionButton(
                        action: LifeAction(-1),
                        icon: Icons.remove,
                        color: Colors.red,
                        label: 'Take Damage',
                      ),
                      AnimatedActionButton(
                        action: LifeAction(1),
                        icon: Icons.add,
                        color: Colors.blue,
                        label: 'Gain Life',
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Pause button
                  const AnimatedActionButton(
                    action: PauseAction(),
                    icon: Icons.pause,
                    color: Colors.purple,
                    label: 'Pause/Resume',
                  ),
                  
                  const Spacer(),
                ],
              ),
            ),
          ),
          
          // Game over overlay
          const GameOverOverlay(),
        ],
      ),
    );
  }
}
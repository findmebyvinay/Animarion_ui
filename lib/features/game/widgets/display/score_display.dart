import 'package:flutter/material.dart';
import 'package:game_demo_app/core/constants/animation_constants.dart';
import 'package:game_demo_app/core/models/game_state.dart';
import 'package:game_demo_app/features/game/widgets/base/game_ui_component.dart';

class ScoreDisplay extends GameUiComponent{
  const ScoreDisplay({super.key});
  @override
  Widget buildContent(BuildContext context, GameState state) {
    return AnimatedContainer(
      duration: AnimationConstants.containerAnimationDuration,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.purple.shade700,
            Colors.blue.shade600
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: Offset(0, 5)
            )
          ]
      ),
      child: Column(
           mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'SCORE',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${state.score}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if(state.isPlaying)...[
            const SizedBox(height: 8,),
            Text(
              'Accuracy: ${state.totalTargets>0? ((state.targetsHit/state.totalTargets)*100).toInt():0}%',
              style: TextStyle(
                color: Colors.brown,
                fontSize: 10
              ),
            )
          ]
        ]
      ));
  }
}
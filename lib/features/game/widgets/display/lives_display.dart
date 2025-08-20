import 'package:flutter/material.dart';
import '../../../../core/models/game_state.dart';
import '../base/game_ui_component.dart';

class LivesDisplay extends GameUiComponent {
  const LivesDisplay({super.key});

  @override
  Widget buildContent(BuildContext context, GameState state) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade700,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, color: Colors.white, size: 20),
          const SizedBox(width: 8),
          Text(
            '${state.lives}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
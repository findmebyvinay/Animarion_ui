  abstract class GameAction {
    const GameAction();
    String get actionName;
    String get actionType;
  }


  class ScoreAction extends GameAction{
    final String scoreType;
    const ScoreAction(this.scoreType);

    @override
    String get actionName=> 'Score: $scoreType';

    @override
    String get actionType=> scoreType;
  }

  class LifeAction extends GameAction{
    final int change;
    const LifeAction(this.change);

    @override 
    String get actionName=> change > 0? 'Life + 1': 'Life - 1';

    @override
    String get actionType=> change >0 ? 'gain_life': 'lose_life';

  }

  class PauseAction extends GameAction{
    const PauseAction();

   @override 
    String get actionName=> 'Pause/Resume';

    @override
    String get actionType=> 'toggle_pause';
 
  }
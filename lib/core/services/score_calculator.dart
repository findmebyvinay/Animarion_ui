class ScoreCalculator {
  static int calculatePoints(int level, String  actionType){
    switch(actionType){
      case 'enemy_kill':
      return 100 * level;
      case 'bonus_pickup':
      return 50*level;
      case 'level_complete':
      return 1000* level;
      default:
      return 0;
    }
  }

  static int calculateLevelUpThreshold(int level){
    return level *1000;
  }
}
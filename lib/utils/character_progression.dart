import '../models/character.dart';
import '../services/game_database.dart';

class CharacterProgression {
  final GameDatabase db;

  CharacterProgression({required this.db});

  int calculateLevelUp(int currentXp, List<int> xpTable) {
    for (int i = xpTable.length - 1; i >= 0; i--) {
      if (currentXp >= xpTable[i]) {
        return i + 1;
      }
    }
    return 1;
  }

  void applyLevelUpBonus(Character character) {
    character.maxHp += 10;
    character.hp = character.maxHp;
  }

  List<String> getAvailableSkills(Character character) {
    if (character.level >= 5) {
      return ['Slash', 'Fireball'];
    }

    if (character.level >= 2) {
      return ['Slash'];
    }

    return [];
  }
}
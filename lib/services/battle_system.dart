import 'dart:math';
import '../models/character.dart';

class BattleSystem {
  final Random random;

  BattleSystem({Random? random}) : random = random ?? Random(42);

  int calculateDamage(Character attacker, Character defender) {
    int baseDamage = attacker.level * 10;
    int defense = defender.level * 5;

    int randomFactor = random.nextInt(5);

    int damage = baseDamage - defense + randomFactor;

    return damage.clamp(0, defender.hp);
  }

  void applyEffect(Character character, String effect) {
    switch (effect) {
      case 'poison':
        character.hp = (character.hp - 5).clamp(0, character.maxHp);
        break;

      case 'heal':
        character.hp = (character.hp + 10).clamp(0, character.maxHp);
        break;

      case 'buff':
        character.maxHp += 5;
        break;
    }
  }

  Character determineWinner(Character a, Character b) {
    return a.hp > b.hp ? a : b;
  }

  int calculateExpGain(Character winner, Character loser) {
    return loser.level * 20;
  }
}
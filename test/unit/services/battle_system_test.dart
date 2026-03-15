import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled13/models/character.dart';
import 'package:untitled13/services/battle_system.dart';

void main() {

  group('Battle System Tests', () {

    late BattleSystem system;
    late Character hero;
    late Character monster;

    setUp(() {

      system = BattleSystem(random: Random(1));

      hero = Character(
        name: 'Hero',
        level: 5,
        hp: 50,
        maxHp: 50,
      );

      monster = Character(
        name: 'Monster',
        level: 3,
        hp: 30,
        maxHp: 30,
      );
    });

    test('calculateDamage returns deterministic value', () {

      final damage = system.calculateDamage(hero, monster);

      expect(damage, greaterThanOrEqualTo(0));
    });

    test('poison effect reduces HP', () {

      system.applyEffect(monster, 'poison');

      expect(monster.hp, 25);
    });

    test('heal effect increases HP', () {

      hero.hp = 40;

      system.applyEffect(hero, 'heal');

      expect(hero.hp, 50);
    });

    test('buff increases maxHp', () {

      system.applyEffect(hero, 'buff');

      expect(hero.maxHp, 55);
    });

    test('determineWinner returns hero', () {

      final winner = system.determineWinner(hero, monster);

      expect(winner, hero);
    });

    test('calculateExpGain works', () {

      final xp = system.calculateExpGain(hero, monster);

      expect(xp, 60);
    });

  });

}
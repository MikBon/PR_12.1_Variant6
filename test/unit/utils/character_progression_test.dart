import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:untitled13/models/character.dart';
import 'package:untitled13/services/game_database.dart';
import 'package:untitled13/utils/character_progression.dart';

class MockGameDatabase extends Mock implements GameDatabase {}

void main() {

  group('Character Progression Tests', () {

    late CharacterProgression progression;
    late MockGameDatabase mockDb;
    late Character hero;

    setUp(() {

      mockDb = MockGameDatabase();

      progression = CharacterProgression(
        db: mockDb,
      );

      hero = Character(
        name: 'Hero',
        level: 1,
        hp: 10,
        maxHp: 10,
      );
    });

    test('calculateLevelUp returns level 2', () {

      final xpTable = [0,100,300,600];

      final level = progression.calculateLevelUp(
        150,
        xpTable,
      );

      expect(level, 2);
    });

    test('applyLevelUpBonus increases HP', () {

      progression.applyLevelUpBonus(hero);

      expect(hero.maxHp, 20);
      expect(hero.hp, 20);
    });

    test('getAvailableSkills level1 empty', () {

      hero.level = 1;

      final skills = progression.getAvailableSkills(hero);

      expect(skills.isEmpty, true);
    });

    test('getAvailableSkills level2 unlocks skill', () {

      hero.level = 2;

      final skills = progression.getAvailableSkills(hero);

      expect(skills.contains('Slash'), true);
    });

    test('getAvailableSkills level5 unlocks two skills', () {

      hero.level = 5;

      final skills = progression.getAvailableSkills(hero);

      expect(skills.length, 2);
    });

  });

}
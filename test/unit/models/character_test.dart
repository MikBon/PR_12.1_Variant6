import 'package:flutter_test/flutter_test.dart';
import 'package:untitled13/models/character.dart';

void main() {

  group('Character Model Tests', () {

    test('toJson converts object correctly', () {

      // Arrange
      final character = Character(
        name: 'Hero',
        level: 2,
        hp: 50,
        maxHp: 100,
      );

      // Act
      final json = character.toJson();

      // Assert
      expect(json['name'], 'Hero');
      expect(json['level'], 2);
      expect(json['hp'], 50);
      expect(json['maxHp'], 100);
    });

    test('fromJson creates object correctly', () {

      // Arrange
      final json = {
        'name': 'Hero',
        'level': 2,
        'hp': 50,
        'maxHp': 100
      };

      // Act
      final character = Character.fromJson(json);

      // Assert
      expect(character.name, 'Hero');
      expect(character.level, 2);
    });

    test('isAlive true when hp > 0', () {

      final character = Character(
        name: 'Hero',
        level: 1,
        hp: 10,
        maxHp: 10,
      );

      expect(character.isAlive, true);
    });

    test('isAlive false when hp = 0', () {

      final character = Character(
        name: 'Hero',
        level: 1,
        hp: 0,
        maxHp: 10,
      );

      expect(character.isAlive, false);
    });

  });

}
# RPG Unit Testing Project (Flutter)
## Опис проєкту

Цей проєкт демонструє **unit тестування бізнес-логіки та моделей даних у Flutter/Dart** на прикладі RPG ігрової механіки.
У проєкті реалізовано тестування:
* моделі персонажа
* бойової системи
* системи прогресії персонажа

Тести написані з використанням **flutter_test** та **mockito**, з дотриманням патерну **AAA (Arrange / Act / Assert)** та логічного групування через `group()`.
Проєкт містить **15+ unit тестів**, які перевіряють коректність роботи ігрових механік.

# Мета роботи

Навчитись писати **unit тести для Dart класів, моделей даних та бізнес-логіки Flutter додатку**, використовуючи:
* flutter_test
* mockito
* детермінований random
* тестування граничних випадків

# Структура проєкту

lib/
├── models/
│   └── character.dart
│
├── services/
│   ├── battle_system.dart
│   └── game_database.dart
│
└── utils/
    └── character_progression.dart


test/
└── unit/
    ├── models/
    │   └── character_test.dart
    │
    ├── services/
    │   └── battle_system_test.dart
    │
    └── utils/
        └── character_progression_test.dart

# Опис компонентів
## Character (Model)

Файл:
`lib/models/character.dart`
Модель персонажа гри, яка містить:
Поля:
* name — ім'я персонажа
* level — рівень
* hp — поточне здоров'я
* maxHp — максимальне здоров'я
Методи:

* `toJson()` — серіалізація у JSON
* `fromJson()` — створення об'єкта з JSON
* `isAlive` — перевірка чи персонаж живий

## BattleSystem

Файл:
`lib/services/battle_system.dart`
Клас, що реалізує логіку бою.
Методи:
### calculateDamage(attacker, defender)
Обчислює нанесену шкоду за формулою:
damage = attacker.level * 10 - defender.level * 5 + random
Random використовується з фіксованим **seed**, щоб тести були детермінованими.

### applyEffect(character, effect)

Застосовує ефекти:
| Effect | Опис           |
| ------ | -------------- |
| poison | зменшує HP     |
| heal   | відновлює HP   |
| buff   | збільшує maxHp |

### determineWinner(character1, character2)

Визначає переможця на основі залишку HP.

### calculateExpGain(winner, loser)

Обчислює отриманий досвід після перемоги.
XP = loser.level * 20

## GameDatabase

Файл:
`lib/services/game_database.dart`
Імітація бази даних гри.
Містить **таблицю XP**, яка використовується для визначення рівня персонажа.

## CharacterProgression

Файл:
`lib/utils/character_progression.dart`
Клас системи розвитку персонажа.
Методи:
### calculateLevelUp(currentXp, xpTable)
Визначає рівень персонажа на основі отриманого досвіду.

### applyLevelUpBonus(character)

При підвищенні рівня:
* збільшується `maxHp`
* відновлюється `hp`

### getAvailableSkills(character)

Повертає список доступних навичок залежно від рівня:
| Level | Skills          |
| ----- | --------------- |
| 1     | none            |
| 2+    | Slash           |
| 5+    | Slash, Fireball |

# Unit тести
Тести знаходяться у папці:
test/unit/

Використано:
* `flutter_test`
* `mockito`
* `group()` для логічного групування тестів

## Тести моделі Character

Перевіряється:
* правильність `toJson`
* правильність `fromJson`
* логіка `isAlive`
Edge cases:
* `hp = 0`
* `hp > 0`

## Тести BattleSystem

Перевіряється:
* обчислення damage
* ефекти poison/heal/buff
* визначення переможця
* обчислення XP
Random використовується з **seed**, щоб результати тестів були однаковими.

## Тести CharacterProgression

Перевіряється:
* визначення рівня за XP
* бонуси підвищення рівня
* доступні навички
Для таблиці XP використовується **mockito (MockGameDatabase)**.

# Кількість тестів

У проєкті реалізовано **15+ unit тестів**, що покривають:
* моделі даних
* бізнес-логіку бою
* систему прогресії персонажа
* граничні випадки

# Використані технології

* Flutter
* Dart
* flutter_test
* mockito

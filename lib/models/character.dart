class Character {
  final String name;
  int level;
  int hp;
  int maxHp;

  Character({
    required this.name,
    required this.level,
    required this.hp,
    required this.maxHp,
  });

  bool get isAlive => hp > 0;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level,
      'hp': hp,
      'maxHp': maxHp,
    };
  }

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'],
      level: json['level'],
      hp: json['hp'],
      maxHp: json['maxHp'],
    );
  }
}
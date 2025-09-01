class Spell {
  final String? id;
  final String? name;
  final String? description;

  Spell.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        name = json['name'],
        description = json['description'];
}

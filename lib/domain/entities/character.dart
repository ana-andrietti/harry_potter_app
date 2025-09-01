class Character {
  final String? id;
  final String? name;
  final List<String>? alternate_names;
  final String? species;
  final String? gender;
  final House? house;
  final String? dateOfBirth;
  final int? yearOfBirth;
  final bool? wizard;
  final String? ancestry;
  final String? eyeColour;
  final String? hairColour;
  final Wand? wand;
  final String? patronus;
  final bool? hogwartsStudent;
  final bool? hogwartsStaff;
  final String? actor;
  final List<String>? alternate_actors;
  final bool? alive;
  final String? imageURL;

  Wand _decodeWand(Map<String, dynamic> json) {
    return Wand();
  }

  Character.fromJson(Map<String, dynamic> json)
      : id = json["id"],
        name = json["name"],
        alternate_names = [],
        species = json["species"],
        gender = json["gender"],
        house = HouseExtension.fromJson(json['house']),
        dateOfBirth = json["dateOfBirth"],
        yearOfBirth = json["yearOfBirth"],
        wizard = json["wizard"],
        ancestry = json["ancestry"],
        eyeColour = json["eyeColour"],
        hairColour = json["hairColour"],
        wand = null,
        patronus = json["patronus"],
        hogwartsStudent = json["hogwartsStudent"],
        hogwartsStaff = json["hogwartsStaff"],
        actor = json["actor"],
        alternate_actors = [],
        alive = json["alive"],
        imageURL = json["image"];
}

class Wand {}

enum House {
  gryffindor,
  hufflepuff,
  ravenclaw,
  slytherin,
}

extension HouseExtension on House {
  static House? fromJson(String value) {
    switch (value.toLowerCase()) {
      case 'gryffindor':
        return House.gryffindor;
      case 'hufflepuff':
        return House.hufflepuff;
      case 'ravenclaw':
        return House.ravenclaw;
      case 'slytherin':
        return House.slytherin;
      default:
        return null;
    }
  }

  String get name => toString().split('.').last.toLowerCase();
}

import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../domain/entities/character.dart';
import '../../../domain/entities/spell.dart';

class HPWebService {
  HPWebService({
    required this.serviceURL,
  });

  final String serviceURL;

  Future<List<Character>> listCharacters(
    House? house,
  ) async {
    var url = '$serviceURL/api/characters';

    if (house != null) {
      url += '/house/${house.name}';
    }

    final response = await http.get(
      Uri.parse(url),
    );

    final decoded = jsonDecode(response.body);

    final list = <Character>[];

    for (final it in decoded) {
      list.add(Character.fromJson(it));
    }

    return list;
  }

  Future<List<Spell>> listSpells() async {
    var url = '$serviceURL/api/spells';

    final response = await http.get(
      Uri.parse(url),
    );

    final decoded = jsonDecode(response.body);

    final list = <Spell>[];

    for (final it in decoded) {
      list.add(Spell.fromJson(it));
    }

    return list;
  }

  Future<Character?> getCharacterDetailsByID(
    String id,
  ) async {
    final url = '$serviceURL/api/character/$id';

    final response = await http.get(
      Uri.parse(url),
    );

    final decoded = jsonDecode(response.body);

    for (final it in decoded) {
      return Character.fromJson(it);
    }
  }
}

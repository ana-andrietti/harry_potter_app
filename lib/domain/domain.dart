import 'package:harry_potter_app/domain/entities/character.dart';

import 'entities/spell.dart';

abstract class CharacterUseCase {
  Future<List<Character>> listCharacters(
    House? house,
  );

  Future<Character?> getCharacterDetailsByID(
    String id,
  );
}

abstract class SpellUseCase {
  Future<List<Spell>> listSpells();
}

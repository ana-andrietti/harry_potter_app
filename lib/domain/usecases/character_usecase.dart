import 'package:harry_potter_app/infrastructure/datastore/repository/hp_webservice.dart';

import '../domain.dart';
import '../entities/character.dart';

CharacterUseCase newCharacterUseCase(HPWebService service) {
  return _CharacterUseCase(service: service);
}

class _CharacterUseCase implements CharacterUseCase {
  _CharacterUseCase({required this.service});

  final HPWebService service;

  /// Returns a list of characters
  /// It can be filtered by house
  @override
  Future<List<Character>> listCharacters(
    House? house,
  ) =>
      service.listCharacters(house);

  /// Returns a character detailed by provided identifier
  @override
  Future<Character?> getCharacterDetailsByID(
    String id,
  ) =>
      service.getCharacterDetailsByID(id);
}

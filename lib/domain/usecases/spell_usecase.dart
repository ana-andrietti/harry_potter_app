import '../../infrastructure/datastore/repository/hp_webservice.dart';
import '../domain.dart';
import '../entities/spell.dart';

SpellUseCase newSpellUseCase(HPWebService service) {
  return _SpellUseCase(service: service);
}

class _SpellUseCase implements SpellUseCase {
  _SpellUseCase({required this.service});

  final HPWebService service;

  /// Returns a list of spells
  @override
  Future<List<Spell>> listSpells() => service.listSpells();
}

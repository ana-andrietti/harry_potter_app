import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/domain/domain.dart';
import 'package:harry_potter_app/domain/usecases/character_usecase.dart';
import 'package:harry_potter_app/domain/usecases/spell_usecase.dart';
import 'package:harry_potter_app/infrastructure/datastore/repository/hp_webservice.dart';
import 'package:provider/provider.dart';

import '../../app_router.dart';

class _HomeState extends ChangeNotifier {
  _HomeState() {
    _init();
  }

  late HPWebService _hpService;

  HPWebService get hpService => _hpService;

  Future<void> _init() async {
    _hpService = HPWebService(
      serviceURL: 'https://hp-api.onrender.com/',
    );
    notifyListeners();
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => _HomeState(),
      child: Consumer<_HomeState>(
        builder: (context, state, child) {
          return MultiProvider(
            providers: [
              Provider<CharacterUseCase>(
                create: (context) => newCharacterUseCase(state.hpService),
              ),
              Provider<SpellUseCase>(
                create: (context) => newSpellUseCase(state.hpService),
              ),
            ],
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                title: const Text('Harry Potter'),
              ),
              body: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.go(characterListRoute);
                    },
                    child: const Text('Characters'),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.go(spellListRoute);
                    },
                    child: const Text('Spells'),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.go(houseListRoute);
                    },
                    child: const Text('Houses'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

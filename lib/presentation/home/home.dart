import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/domain/domain.dart';
import 'package:harry_potter_app/domain/usecases/character_usecase.dart';
import 'package:harry_potter_app/domain/usecases/spell_usecase.dart';
import 'package:harry_potter_app/infrastructure/datastore/repository/hp_webservice.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';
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
      serviceURL: 'https://hp-api.onrender.com',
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
            child: MaterialApp.router(
              theme: ThemeData(
                primaryColor: const Color.fromRGBO(0, 0, 50, 1),
                secondaryHeaderColor: const Color.fromRGBO(255, 215, 0, .5),
              ),
              debugShowCheckedModeBanner: false,
              routerConfig: routerConfig,
            ),
          );
        },
      ),
    );
  }
}

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).secondaryHeaderColor,
        title: StandardText(
          'Harry Potter',
          color: Theme.of(context).primaryColor,
        ),
      ),
      body: Center(
        child: GridView.count(
          shrinkWrap: true,
          childAspectRatio: 5,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          crossAxisCount: 2,
          children: [
            GestureDetector(
              onTap: () {
                context.go(characterListRoute);
              },
              child: const _MenuItem(text: 'Characters'),
            ),
            GestureDetector(
              onTap: () {
                context.go(spellListRoute);
              },
              child: const _MenuItem(text: 'Spells'),
            ),
            GestureDetector(
              onTap: () {
                context.go(houseListRoute);
              },
              child: const _MenuItem(text: 'Houses'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.blueGrey,
      ),
      width: 40,
      height: 40,
      child: Center(
        child: StandardText(
          text,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}

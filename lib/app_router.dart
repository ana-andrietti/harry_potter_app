import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/presentation/characters/character_details.dart';
import 'package:harry_potter_app/presentation/characters/characters_list.dart';
import 'package:harry_potter_app/presentation/characters/house_list.dart';
import 'package:harry_potter_app/presentation/home/home.dart';
import 'package:harry_potter_app/presentation/spells/spell_list.dart';

import 'domain/entities/character.dart';

const characterListRoute = '/characters';
const characterListNamedRoute = 'characters';
const characterDetailsRoute = 'details/:id';
const characterDetailsNamedRoute = 'characterDetails';
const spellListRoute = '/spells';
const houseListRoute = '/houses';

final routerConfig = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePageScreen(),
    ),
    GoRoute(
      name: characterListNamedRoute,
      path: characterListRoute,
      builder: (context, state) {
        House? house;

        if (state.extra != null) {
          house = state.extra as House?;
        }

        return CharactersList(initialHouse: house);
      },
      routes: [
        GoRoute(
          name: characterDetailsNamedRoute,
          path: characterDetailsRoute,
          builder: (context, state) {
            return CharacterDetails(id: state.pathParameters['id'] ?? '');
          },
        ),
      ],
    ),
    GoRoute(
      path: spellListRoute,
      builder: (context, state) => const SpellList(),
    ),
    GoRoute(
      path: houseListRoute,
      builder: (context, state) => const HouseList(),
    ),
  ],
);

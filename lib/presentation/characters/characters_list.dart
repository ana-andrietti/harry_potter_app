import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/domain/domain.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';

import 'package:provider/provider.dart';

import '../../app_router.dart';
import '../../domain/entities/character.dart';

class _CharactersListState extends ChangeNotifier {
  _CharactersListState(final House? house, {required this.useCase}) {
    _selectedHouse = house;
    _loadList();
  }

  final CharacterUseCase useCase;
  House? _selectedHouse;

  final List<Character> _list = [];
  bool loading = false;

  House? get selectedHouse => _selectedHouse;

  List<Character> get list => _list;

  set selectedHouse(House? value) {
    _selectedHouse = value;
    _loadList();
    notifyListeners();
  }

  Future<void> _loadList() async {
    loading = true;
    notifyListeners();

    final responseList = await useCase.listCharacters(_selectedHouse);

    _list
      ..clear()
      ..addAll(responseList);

    loading = false;
    notifyListeners();
  }
}

class CharactersList extends StatelessWidget {
  const CharactersList({super.key, this.initialHouse});

  final House? initialHouse;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => _CharactersListState(
        initialHouse,
        useCase: Provider.of(context),
      ),
      child: Consumer<_CharactersListState>(
        builder: (context, state, child) {
          return Material(
            child: Column(
              children: [
                if (initialHouse == null)
                  SizedBox(
                    width: 100,
                    height: 50,
                    child: DropdownButton<House>(
                      value: state.selectedHouse,
                      items: House.values.map((House option) {
                        return DropdownMenuItem<House>(
                          value: option,
                          child: Text(option.toString().split('.').last),
                        );
                      }).toList(),
                      onChanged: (House? newValue) {
                        state.selectedHouse = newValue;
                      },
                    ),
                  ),
                state.loading
                    ? const CircularProgressIndicator()
                    : Expanded(
                        child: ListView.builder(
                          itemCount: state.list.length,
                          itemBuilder: (context, index) {
                            final item = state.list[index];
                            return _ItemList(character: item);
                          },
                        ),
                      )
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ItemList extends StatelessWidget {
  const _ItemList({required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          if (character.id?.isNotEmpty ?? false) {
            return;
          }

          context.goNamed(
            characterDetailsNamedRoute,
            pathParameters: {'id': character.id!},
          );
        },
        child: Row(
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: Image.network(
                height: 60,
                width: 60,
                character.imageURL ?? '',
                errorBuilder: (context, _, __) {
                  return const Icon(Icons.image_not_supported_outlined);
                },
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StandardText(character.name ?? ''),
                StandardText(character.actor ?? ''),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: _colorByHouse(character.house),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 4.0,
                  vertical: 2.0,
                ),
                child: StandardText(character.house?.name ?? ''),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Color _colorByHouse(House? house) {
  switch (house) {
    case House.gryffindor:
      return Colors.red;
    case House.hufflepuff:
      return Colors.yellow;
    case House.slytherin:
      return Colors.green;
    case House.ravenclaw:
      return Colors.blue;
    default:
      return Colors.grey;
  }
}

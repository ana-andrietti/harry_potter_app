import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/domain/domain.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';

import 'package:provider/provider.dart';

import '../../app_router.dart';
import '../../domain/entities/character.dart';

class _CharactersListState extends ChangeNotifier {
  _CharactersListState(
    final House? house, {
    required this.useCase,
  }) {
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
        useCase: Provider.of(context, listen: false),
      ),
      child: Consumer<_CharactersListState>(
        builder: (context, state, child) {
          return Material(
            child: Scaffold(
              backgroundColor: Theme.of(context).primaryColor,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (initialHouse == null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Theme.of(context).secondaryHeaderColor,
                          ),
                        ),
                        width: 130,
                        padding: const EdgeInsets.only(left: 8),
                        alignment: Alignment.topLeft,
                        height: 50,
                        child: DropdownButton<House>(
                          underline: const SizedBox(),
                          selectedItemBuilder: (BuildContext context) {
                            return House.values.map((House option) {
                              final (content, _) = _colorsByHouse(
                                option,
                                context,
                              );
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: StandardText(
                                  option.name,
                                  color: content,
                                ),
                              );
                            }).toList();
                          },
                          menuWidth: 140,
                          value: state.selectedHouse,
                          items: House.values.map((House option) {
                            return DropdownMenuItem<House>(
                              value: option,
                              child: Text(option.toString().split('.').last),
                            );
                          }).toList(),
                          onChanged: (House? newValue) {
                            if (state.selectedHouse == newValue) {
                              state.selectedHouse = null;
                              return;
                            }
                            state.selectedHouse = newValue;
                          },
                        ),
                      ),
                    ),
                  state.loading
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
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
    final (content, border) = _colorsByHouse(character.house, context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey,
        ),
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
              Container(
                padding: const EdgeInsets.only(left: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(60),
                ),
                width: 40,
                height: 40,
                child: Image.network(
                  fit: BoxFit.cover,
                  height: 60,
                  width: 60,
                  character.imageURL ?? '',
                  errorBuilder: (context, _, __) {
                    return const Icon(Icons.image_not_supported_outlined);
                  },
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StandardText(character.name ?? ''),
                      StandardText(
                        character.actor ?? '',
                        color: Colors.grey.shade800,
                        fontSize: 12,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Container(
                  alignment: Alignment.topRight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: border),
                    color: content,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4.0,
                      vertical: 2.0,
                    ),
                    child: StandardText(
                      character.house?.name ?? '',
                      color: border,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

(Color, Color) _colorsByHouse(House? house, BuildContext context) {
  switch (house) {
    case House.gryffindor:
      return (Colors.red.shade900, Theme.of(context).secondaryHeaderColor);
    case House.hufflepuff:
      return (Colors.yellow.shade700, Theme.of(context).primaryColor);
    case House.slytherin:
      return (Colors.green.shade500, Colors.grey.shade800);
    case House.ravenclaw:
      return (Colors.blue.shade900, Theme.of(context).secondaryHeaderColor);
    default:
      return (Colors.transparent, Colors.transparent);
  }
}

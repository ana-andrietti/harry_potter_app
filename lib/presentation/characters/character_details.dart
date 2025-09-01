import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:harry_potter_app/domain/domain.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import '../../domain/entities/character.dart';

class _CharacterDetailsState extends ChangeNotifier {
  _CharacterDetailsState(
    final String characterID, {
    required this.useCase,
  }) {
    _init(characterID);
  }

  final CharacterUseCase useCase;
  late final Character _character;

  bool loading = false;

  Character get character => _character;

  Future<void> _init(String characterID) async {
    loading = true;
    notifyListeners();

    final detailed = await useCase.getCharacterDetailsByID(characterID);

    if (detailed != null) {
      _character = detailed;
    }

    loading = false;
    notifyListeners();
  }
}

class CharacterDetails extends StatelessWidget {
  const CharacterDetails({
    super.key,
    required this.id,
  });

  final String id;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => _CharacterDetailsState(
        id,
        useCase: Provider.of(context),
      ),
      child: Consumer<_CharacterDetailsState>(
        builder: (context, state, child) {
          return state.loading
              ? const CircularProgressIndicator()
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    child: Row(
                      children: [
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: Image.network(state.character.imageURL ?? ''),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StandardText(state.character.name ?? ''),
                            StandardText(state.character.actor ?? ''),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.red,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4.0,
                              vertical: 2.0,
                            ),
                            child:
                                StandardText(state.character.house?.name ?? ''),
                          ),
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

import 'package:flutter/material.dart';
import 'package:harry_potter_app/domain/domain.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/spell.dart';

class _SpellListState extends ChangeNotifier {
  _SpellListState({required this.useCase}) {
    _init();
  }

  final SpellUseCase useCase;
  final List<Spell> _list = [];

  bool loading = false;

  List<Spell> get list => _list;

  Future<void> _init() async {
    loading = true;
    notifyListeners();

    final responseList = await useCase.listSpells();

    _list
      ..clear()
      ..addAll(responseList);

    loading = false;
    notifyListeners();
  }
}

class SpellList extends StatelessWidget {
  const SpellList({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => _SpellListState(
        useCase: Provider.of(context),
      ),
      child: Consumer<_SpellListState>(
        builder: (context, state, child) {
          return state.loading
              ? const CircularProgressIndicator()
              : ListView.builder(
                  itemCount: state.list.length,
                  itemBuilder: (context, index) {
                    final item = state.list[index];

                    return _ItemList(spell: item);
                  },
                );
        },
      ),
    );
  }
}

class _ItemList extends StatelessWidget {
  const _ItemList({required this.spell});

  final Spell spell;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StandardText(spell.name ?? ''),
              StandardText(spell.description ?? ''),
            ],
          ),
        ],
      ),
    );
  }
}

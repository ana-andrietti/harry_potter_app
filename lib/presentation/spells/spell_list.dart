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
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: ChangeNotifierProvider(
        create: (context) => _SpellListState(
          useCase: Provider.of(context, listen: false),
        ),
        child: Consumer<_SpellListState>(
          builder: (context, state, child) {
            return state.loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ListView.builder(
                    itemCount: state.list.length,
                    itemBuilder: (context, index) {
                      final item = state.list[index];

                      return _ItemList(spell: item);
                    },
                  );
          },
        ),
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
      padding: const EdgeInsets.all(4.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StandardText(
                spell.name ?? '',
                color: Theme.of(context).primaryColor,
              ),
              StandardText(
                spell.description ?? '',
                color: Colors.grey.shade700,
                fontSize: 14,
                maxLines:2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';

import '../../app_router.dart';
import '../../domain/entities/character.dart';

class HouseList extends StatelessWidget {
  const HouseList({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: House.values.length,
      itemBuilder: (context, index) {
        final item = House.values[index];

        return _ItemList(house: item);
      },
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.0,
        crossAxisSpacing: 10.0,
        mainAxisSpacing: 10.0,
      ),
    );
  }
}

class _ItemList extends StatelessWidget {
  const _ItemList({required this.house});

  final House house;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          context.goNamed(
            characterListNamedRoute,
            extra: house,
          );
        },
        child: Row(
          children: [
            Image.asset(
              'img/${house.name}.webp',
              height: 60,
              width: 60,
            ),
            StandardText(house.name),
          ],
        ),
      ),
    );
  }
}

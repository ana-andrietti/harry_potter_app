import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:harry_potter_app/presentation/utils/standard_text.dart';

import '../../app_router.dart';
import '../../domain/entities/character.dart';

class HouseList extends StatelessWidget {
  const HouseList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Center(
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: House.values.length,
          itemBuilder: (context, index) {
            final item = House.values[index];

            return _ItemList(house: item);
          },
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2,
            crossAxisSpacing: 0.0,
            mainAxisSpacing: 0.0,
          ),
        ),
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
      child: InkWell(
        onTap: () {
          context.goNamed(
            characterListNamedRoute,
            extra: house,
          );
        },
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.white,
              width: 60,
              height: 60,
              child: Image.asset(
                fit: BoxFit.fill,
                'img/${house.name}.webp',
                height: 60,
                width: 60,
              ),
            ),
            StandardText(house.name, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

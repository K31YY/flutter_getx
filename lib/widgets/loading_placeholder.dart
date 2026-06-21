import 'package:flutter/material.dart';
import 'package:flutter_project_getx/widgets/shop_card_decoration.dart';

class LoadingPlaceholder extends StatelessWidget {
  final List<String> titles;

  const LoadingPlaceholder({super.key, required this.titles});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 20),
      child: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...List.generate(titles.length, (index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titles[index]),
                Container(
                  margin: EdgeInsets.only(right: 10),
                  height: 200,
                  width: 150,
                  decoration: ShopCardDecoration.placeholder(),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

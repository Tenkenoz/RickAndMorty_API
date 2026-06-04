import 'package:flutter/material.dart';
import 'LabelText.dart';

class CharacterInfo extends StatelessWidget {
  final String name;
  final String status;
  final String species;

  const CharacterInfo({
    super.key,
    required this.name,
    required this.status,
    required this.species,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LabelText(
            text: name,
          ),
          const SizedBox(height: 4),
          Text(
            "$status - $species",
            style: Theme.of(context).textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

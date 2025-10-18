import 'package:flutter/material.dart';
import 'package:rick_and_morty_app/models/character.dart';

class CharacterDetailScreen extends StatelessWidget {
  final Character character;

  const CharacterDetailScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(character.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: 'character_image_${character.id}',
              child: Image.network(
                character.image,
                fit: BoxFit.cover,
                height: 300,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        character.name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 16),
                      _buildDetailRow('Status:', character.status,
                          icon: Icons.monitor_heart,
                          color: character.status == 'Alive' ? Colors.green : Colors.red),
                      const Divider(height: 24),
                      _buildDetailRow('Espécie:', character.species, icon: Icons.psychology),
                      const Divider(height: 24),
                      _buildDetailRow('Gênero:', character.gender, icon: Icons.transgender),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {IconData? icon, Color? color}) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: color ?? Colors.grey.shade600),
          const SizedBox(width: 12),
        ],
        Text(
          '$label ',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 16, color: color),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
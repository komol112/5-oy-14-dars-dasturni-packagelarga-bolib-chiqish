import 'package:data/data.dart';
import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  final Player player;

  const ScoreCard({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(player.name),
        trailing: Text("Score: ${player.scroe}"),
      ),
    );
  }
}

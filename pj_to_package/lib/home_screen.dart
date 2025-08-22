import 'package:core/core.dart';
import 'package:data/data.dart';
import 'package:data/game_repos.dart';
import 'package:flutter/material.dart';
import 'package:shared_ui/shared_ui.dart';

class HomeScreen extends StatefulWidget {
  static final path = "/home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GameRepository _repository = GameRepository();
  final TextEditingController _nameController = TextEditingController();

  Player? _selectedPlayer;
  final TextEditingController _scoreController = TextEditingController();

  void _addPlayer() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        final newPlayer = Player(name: _nameController.text);
        _repository.addPlayer(newPlayer);
        _selectedPlayer = newPlayer;
      });
      _nameController.clear();
    }
  }

  void _addScore() {
    if (_selectedPlayer != null && _scoreController.text.isNotEmpty) {
      setState(() {
        _repository.updateScroe(
          _selectedPlayer!.name,
          int.parse(_scoreController.text),
        );
      });
      _scoreController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPlayer = _repository.players.isNotEmpty
        ? _repository.getTopPlater()
        : null;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(172, 124, 77, 255),
              Color.fromARGB(103, 116, 44, 216),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  AppConstants.appName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),

                // O‘yinchi qo‘shish
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: "Yangi o‘yinchi ismi",
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: _addPlayer,
                          icon: const Icon(Icons.person_add),
                          label: const Text("O‘yinchi qo‘sh"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Ball qo‘shish
                if (_repository.players.isNotEmpty)
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          DropdownButton<Player>(
                            isExpanded: true,
                            value: _selectedPlayer,
                            hint: const Text("O‘yinchini tanlang"),
                            items: _repository.players
                                .map(
                                  (p) => DropdownMenuItem(
                                    value: p,
                                    child: Text(p.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedPlayer = value;
                              });
                            },
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _scoreController,
                            decoration: const InputDecoration(
                              labelText: "Qo‘shimcha ball",
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: _addScore,
                            icon: const Icon(Icons.add_chart),
                            label: const Text("Ball qo‘sh"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 16),

                if (topPlayer != null)
                  Text(
                    "Eng yuqori score: ${topPlayer.name} \n🏆${topPlayer.scroe}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),

                const SizedBox(height: 16),

                // Score list
                Expanded(
                  child: ListView.separated(
                    itemCount: _repository.players.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      return ScoreCard(player: _repository.players[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

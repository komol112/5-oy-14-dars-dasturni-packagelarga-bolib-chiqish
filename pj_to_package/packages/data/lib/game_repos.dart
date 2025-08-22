import 'package:data/data.dart';

class GameRepository {
  final List<Player> _player = [];

  void addPlayer(Player player) {
    _player.add(player);
  }

  void updateScroe(String name, int score) {
    final player = _player.firstWhere((element) => element.name == name);
    player.scroe += score;
  }

  Player getTopPlater() {
    _player.sort((a, b) => b.scroe.compareTo(a.scroe));
    return _player.first;
  }

  List<Player> get players => _player;
}

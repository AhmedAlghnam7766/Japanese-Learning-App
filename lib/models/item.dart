import 'package:audioplayers/audioplayers.dart';

class ItemModel {
  final String? image;
  final String audio;
  final String enName;
  final String jpName;

  const ItemModel({
    required this.image,
    required this.audio,
    required this.enName,
    required this.jpName,
  });

  void playSound() {
    final player = AudioPlayer();
    player.play(AssetSource(audio));
  }
}

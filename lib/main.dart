import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  void playSound(int soundNumber) {
    final player = AudioPlayer();
    player.play(AssetSource('note$soundNumber.wav'));
  }

  Expanded buildKey({required Color color, required int soundPlay}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
        onPressed: () {
          playSound(soundPlay);
        },
        child: Container(color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              buildKey(color: Colors.red, soundPlay: 1),
              buildKey(color: Colors.orange, soundPlay: 2),
              buildKey(color: Colors.yellow, soundPlay: 3),
              buildKey(color: Colors.green, soundPlay: 4),
              buildKey(color: Colors.teal, soundPlay: 5),
              buildKey(color: Colors.blue, soundPlay: 6),
              buildKey(color: Colors.purple, soundPlay: 7),
            ],
          ),
        ),
      ),
    );
  }
}

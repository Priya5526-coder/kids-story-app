import 'dart:io';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class AudioPlayerButton extends StatefulWidget {
  final String? audioUrl;
  final String? localAudioPath;

  const AudioPlayerButton({
    super.key,
    this.audioUrl,
    this.localAudioPath,
  });

  @override
  State<AudioPlayerButton> createState() => _AudioPlayerButtonState();
}

class _AudioPlayerButtonState extends State<AudioPlayerButton> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;

  bool get hasLocalAudio =>
      widget.localAudioPath != null &&
      widget.localAudioPath!.isNotEmpty &&
      File(widget.localAudioPath!).existsSync();

  @override
  void initState() {
    super.initState();

    // 🔥 When audio finishes
    _player.onPlayerComplete.listen((event) {
      setState(() {
        isPlaying = false;
      });
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
  if (isPlaying) {
    // Pause instead of stop
    await _player.pause();
    setState(() => isPlaying = false);
    return;
  }

  // Resume if paused
  if (_player.state == PlayerState.paused) {
    await _player.resume();
    setState(() => isPlaying = true);
    return;
  }

  if (hasLocalAudio) {
    await _player.play(DeviceFileSource(widget.localAudioPath!));
    setState(() => isPlaying = true);
    return;
  }

  if (widget.audioUrl != null && widget.audioUrl!.isNotEmpty) {
    await _player.play(UrlSource(widget.audioUrl!));
    setState(() => isPlaying = true);
  }
}

  @override
  Widget build(BuildContext context) {
    if (!hasLocalAudio &&
        (widget.audioUrl == null || widget.audioUrl!.isEmpty)) {
      return const Icon(Icons.volume_off, color: Colors.grey);
    }

    return IconButton(
      icon: Icon(
        isPlaying
            ? Icons.stop_circle   // 🔥 show stop icon while playing
            : hasLocalAudio
                ? Icons.play_circle_filled
                : Icons.play_circle_outline,
        size: 40,
        color: hasLocalAudio ? Colors.green : Colors.deepPurple,
      ),
      onPressed: _toggle,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import '../models/channel.dart';

class PlayerScreen extends StatefulWidget {
  final Channel channel;
  final List<Channel> allChannels;
  const PlayerScreen({super.key, required this.channel, required this.allChannels});
  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  VideoPlayerController? _vp;
  ChewieController? _chewie;
  late int _index;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
    _index = widget.allChannels.indexWhere((c) => c.url == widget.channel.url);
    _load(widget.channel);
  }

  Future<void> _load(Channel ch) async {
    _chewie?.dispose();
    await _vp?.dispose();
    _vp = VideoPlayerController.networkUrl(Uri.parse(ch.url));
    await _vp!.initialize();
    _chewie = ChewieController(
      videoPlayerController: _vp!,
      autoPlay: true,
      looping: false,
      aspectRatio: 16 / 9,
      materialProgressColors: ChewieProgressColors(
        playedColor: const Color(0xFFE50914),
        handleColor: const Color(0xFFE50914),
        backgroundColor: Colors.grey,
        bufferedColor: Colors.white24,
      ),
    );
    if (mounted) setState(() {});
  }

  void _change(int delta) {
    final n = (_index + delta) % widget.allChannels.length;
    final ni = n < 0 ? widget.allChannels.length - 1 : n;
    setState(() => _index = ni);
    _load(widget.allChannels[ni]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    _chewie?.dispose();
    _vp?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ch = widget.allChannels[_index];
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, title: Text(ch.name)),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: _chewie != null && _vp!.value.isInitialized
                ? Chewie(controller: _chewie!)
                : const Center(child: CircularProgressIndicator(color: Color(0xFFE50914))),
          ),
          Container(
            color: const Color(0xFF1A1A1F),
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(icon: const Icon(Icons.skip_previous, color: Colors.white, size: 32), onPressed: () => _change(-1)),
                IconButton(icon: const Icon(Icons.refresh, color: Colors.white, size: 32), onPressed: () => _load(ch)),
                IconButton(icon: const Icon(Icons.skip_next, color: Colors.white, size: 32), onPressed: () => _change(1)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.allChannels.length,
              itemBuilder: (_, i) {
                final c = widget.allChannels[i];
                final sel = i == _index;
                return ListTile(
                  tileColor: sel ? const Color(0xFFE50914).withOpacity(0.2) : null,
                  title: Text(c.name, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(c.category, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  onTap: () { setState(() => _index = i); _load(c); },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

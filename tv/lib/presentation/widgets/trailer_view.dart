import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// Plays a YouTube trailer on its own full-screen, landscape page.
///
/// Open it with [TrailerView.open]. Closing it (close button or back)
/// returns to the previous page in portrait.
class TrailerView extends StatefulWidget {
  /// YouTube video ID of the trailer.
  final String videoUrl;

  const TrailerView({
    super.key,
    required this.videoUrl,
  });

  static Future<void> open(BuildContext context, String videoId) {
    return Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: true,
        barrierColor: Colors.black,
        pageBuilder: (_, __, ___) => TrailerView(videoUrl: videoId),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  State<TrailerView> createState() => _TrailerViewState();
}

class _TrailerViewState extends State<TrailerView> {
  late final YoutubePlayerController _controller =
      YoutubePlayerController.fromVideoId(
    videoId: widget.videoUrl,
    autoPlay: true,
  );

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _controller.close();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    // Return to portrait, then release the lock so auto-rotate works again.
    SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp])
        .then((_) => Future<void>.delayed(const Duration(milliseconds: 600)))
        .then((_) => SystemChrome.setPreferredOrientations(const []));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: YoutubePlayer(
              controller: _controller,
              backgroundColor: Colors.black,
              // This page is already full screen and landscape.
              autoFullScreen: false,
              autoPlayWhenVisible: false,
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  key: const Key('closeTrailer'),
                  tooltip: 'Close trailer',
                  onPressed: () => Navigator.of(context).maybePop(),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black54,
                  ),
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

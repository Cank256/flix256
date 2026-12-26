import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TrailerView extends StatelessWidget {
  final String videoUrl;


  const TrailerView({
    super.key,
    required this.videoUrl,
  });

  @override
  Widget build(BuildContext context)  => YoutubePlayerBuilder(
    player: YoutubePlayer(
      controller: YoutubePlayerController(
          initialVideoId: videoUrl, //Add videoID.
      ),
    ), 
    builder: (context, player) => Scaffold(
      body: Column(
        children: [
          player
        ]
      ),
    )
  );
}



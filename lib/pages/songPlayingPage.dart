import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:marquee/marquee.dart';
import 'package:sagatunes/utils/colors.dart';

import '../services/jiosaavn_service.dart';

class SongPlayingPage extends StatefulWidget {

  final String image;
  final String songName;
  final String artist;
  final String songId;
  String currentTitle = "";
  String currentArtist = "";
  String currentImage = "";

  SongPlayingPage({
    super.key,
    required this.image,
    required this.artist,
    required this.songName,
    required this.songId
  });

  @override
  State<SongPlayingPage> createState() => _SongPlayingPage();
}

class _SongPlayingPage extends State<SongPlayingPage>{
  String currentTitle = "";
  String currentArtist = "";
  String currentImage = "";
  final AudioPlayer player = AudioPlayer();
  Duration position = Duration.zero;
  Duration duration = Duration.zero;
  bool isPlaying =false;
  String? songUrl;
  String formatDuration(Duration d){
    String twoDigits(int n) => n.toString().padLeft(2,'0');

    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));

    return "$minutes:$seconds";
  }
  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    currentTitle = widget.songName;
    currentArtist = widget.artist;
    currentImage = widget.image;
    loadSong();
    player.playerStateStream.listen((state) {

      setState(() {
        isPlaying = state.playing;
      });
    });


    player.positionStream.listen((p){
      setState(() {
        position =p;
      });
    });
    player.durationStream.listen((d){
      if(d !=null){
        setState(() {
          duration = d;
        });
      }
    });
  }
  Future<void> loadSong() async {
    try {
      final res = await JioSaavnService.getSongDetails(widget.songId);

      final song = res['data'][0];

      print("API Song ID: ${song['id']}");
      print("API Song Name: ${song['name']}");

      // Verify API returned the correct song
      final apiName =
      song['name'].replaceAll('&quot;', '"');

      if (song['id'] != widget.songId ||
          apiName != widget.songName) {
        print("⚠ Wrong song returned by API");
        print("UI Song: ${widget.songName}");
        print("API Song: $apiName");
        return;
      }

      final downloads = song['downloadUrl'];

      if (downloads == null || downloads.isEmpty) {
        print("❌ No download URL found");
        return;
      }

      final url = downloads.last['url'];

      print("AUDIO URL: $url");

      await player.setUrl(url);
      await player.play();

    } catch (e) {
      print("ERROR: $e");
    }
  }
  void togglePlayPause() async{
    if(isPlaying){
      await player.pause();

    }else{
      await player.play();
    }
    setState(() {
      isPlaying =player.playing;
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Stack(
        fit: StackFit.expand,
        children:[
          Image.network(
            widget.image,
            fit: BoxFit.cover,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 40,
              sigmaY: 48
            ),
              child:Container(
                color: Colors.black.withOpacity(0.5),
              )
          ),

          SafeArea(
            child: Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Text(
                  currentTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.ios_share),
                  ),
                ],
              ),
          Expanded(
          child: Padding(padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10,),
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(15),
                child: Image.network(
                  currentImage,
                  width: 400,
                  height: 400,
                  fit: BoxFit.cover,
                )
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 30,
                            child: Marquee(
                              text: currentTitle,
                              velocity: 30,
                              blankSpace: 50,
                              startPadding: 20,
                              fadingEdgeEndFraction: 1.0,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),

                          Text(
                            currentArtist,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 30,),

                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.add_circle_outline,
                      ),
                      iconSize: 25,
                    ),
                  ],
                ),
              ),
               Slider(
                min: 0,
                max: duration.inSeconds.toDouble(),
                value: position.inSeconds.clamp(
                  0,
                  duration.inSeconds,
                ).toDouble(),
                 onChanged: (value) async{
                  await player.seek(
                    Duration(
                      seconds: value.toInt(),
                    )
                  );
                 },
              ),
              Padding(padding: const EdgeInsetsGeometry.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatDuration(position),style: TextStyle(color: AppColors.textSecondary),),
                  Text(formatDuration(duration),style: TextStyle(color: AppColors.textSecondary),)
                ],
              ),
              ),
              Padding(padding: const EdgeInsetsGeometry.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: (){}, icon: Icon(Icons.shuffle),iconSize: 20,), //Shuffle Buttion

                  IconButton(onPressed: (){}, icon: Icon(Icons.skip_previous),iconSize: 40,), //Previous button

                  IconButton(
                    onPressed: togglePlayPause  ,
                    icon: Icon(isPlaying ? Icons.pause_circle: Icons.play_circle,
                      color: Colors.white,
                    ),
                    iconSize: 60,), //PlayButton

                  IconButton(onPressed: (){}, icon: Icon(Icons.skip_next),iconSize: 40,),

                  IconButton(onPressed: (){}, icon: Icon(Icons.repeat),iconSize: 20,),
                ],
              ),
              )
            ],
          ),
          ),
        ),
    ],
      ),)])
    );
  }
}

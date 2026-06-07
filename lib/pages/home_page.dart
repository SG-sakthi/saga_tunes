import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sagatunes/data/mock_artists.dart';
import 'package:sagatunes/pages/songPlayingPage.dart';
import 'package:sagatunes/utils/app_Strings.dart';
import 'package:sagatunes/utils/colors.dart';
import 'package:sagatunes/widgets/MusicCards.dart';
import 'package:sagatunes/widgets/artistGalleryCards.dart';
import 'package:sagatunes/widgets/titleWidget.dart';
import '../models/api_songs.dart';
import '../services/jiosaavn_service.dart';
import '../widgets/buildCategoryCards.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePage();
}

class _HomePage extends State<HomePage>{
  List<ApiSongs> songs =[];
  List<ApiSongs> hits =[];
  List<ApiSongs> trending =[];
  bool isLoading = false;

  @override
  void initState(){
    super.initState();
    loadLatestSongs();
    hitSongs();
    loadTrendingSongs();
  }
  Future<void> loadLatestSongs() async {
    try {
      final results = await JioSaavnService.searchSongs("Anirudh");

      for (var song in results) {
        print("${song.id} -> ${song.title}");
      }

      setState(() {
        songs = results;
      });
    } catch (e) {
      print(e);
    }
  }
  Future<void> hitSongs() async {
    try {
      final results = await JioSaavnService.searchSongs("Tamil Hits");

      setState(() {
        hits = results;
      });
    } catch (e) {
      print(e);
    }
  }
  Future<void> loadTrendingSongs() async {
    try {
      final results = await JioSaavnService.searchSongs("Trending Tamil Songs");

      setState(() {
        trending = results;
      });
    } catch (e) {
      print(e);
    }
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      appBar: AppBar(
        titleSpacing: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: CircleAvatar(
            backgroundColor: AppColors.background,
            child: const Icon(                     //TODO: CHOOSE AVATAR FOR THE PROFILE
              Icons.person,
              color:Colors.white
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             const Text(
              "Welcome,",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            Text(
              AppStrings.userName,                      //TODO :NAME OF THE USER
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
              ),
            )
          ],
        ),
        actions: [
          IconButton(onPressed: (){},
              icon:const Icon(Icons.settings) )
        ],
      ),
      body: songs.isEmpty
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ListView(
          children: [
            SizedBox(
              height: 25,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  buildCategoryCard("Trending"),
                  buildCategoryCard("Pop"),
                  buildCategoryCard("Romantic"),
                  buildCategoryCard("Workouts"),
                  buildCategoryCard("Party"),
                  buildCategoryCard("Devotional"),
                  buildCategoryCard("Dance"),
                ],
              ),
            ),
              titleWidget("Listen The Latest"),
              SizedBox(
                height: 175,
                child:ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: min(4, songs.length),
                    itemBuilder: (context, index) {
                      print(
                          "CARD => ${songs[index].title} | ${songs[index].id}"
                      );

                      return MusicCards(
                        image: songs[index].image,
                        songName: songs[index].title,
                        musicDirector: songs[index].artist,
                        onTap: () {
                          print("Clicked:");
                          print("ID: ${songs[index].id}");
                          print("TITLE: ${songs[index].title}");

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SongPlayingPage(
                                image: songs[index].image,
                                artist: songs[index].artist,
                                songName: songs[index].title,
                                songId: songs[index].id,
                              ),
                            ),
                          );
                        },
                      );
                  }
                )
              ),
            SizedBox(
                height: 175,
                child:ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: min(4, songs.length-4),
                    itemBuilder: (context, index){
                      final songIndex = index +4;
                      return MusicCards(
                        image: songs[songIndex].image,
                        songName: songs[songIndex].title,
                        musicDirector: songs[songIndex].artist,
                        onTap: (){
                          Navigator.push(context,
                          MaterialPageRoute(
                              builder:(_) =>SongPlayingPage(
                                  image: songs[songIndex].image,
                                  artist: songs[songIndex].artist,
                                  songName:songs[songIndex].title,
                                  songId: songs[index].id,
                                  ),
                          )
                          );
                      },
                      );
                    }
                )
            ),
            titleWidget("Artist You May Like"),
              SizedBox(
                height: 240,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount : artists.length,
                    itemBuilder: (context, index) {
                      return ArtistCards(artistImage: artists[index].artistImage, artistName: artists[index].artistName);
                    }
                ),
              ),
            titleWidget("Today's Biggest Hit"),
            SizedBox(
                height: 175,
                child:ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount:min(10, hits.length),
                    itemBuilder: (context, index){
                      return MusicCards(image: hits[index].image, songName: hits[index].title, musicDirector: hits[index].artist,onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(
                              builder:(_) =>SongPlayingPage(
                                  image: hits[index].image,
                                  artist: hits[index].artist,
                                  songName:hits[index].title,
                                  songId: hits[index].id,),
                            )
                        );
                      },);
                    }
                )
            ),
            titleWidget("Trending Now"),
            SizedBox(
                height: 175,
                child:ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount:min(10, trending.length),
                    itemBuilder: (context, index){
                      final reverseIndex = 10 -1-index;
                      return MusicCards(image: trending[reverseIndex].image, songName: trending[reverseIndex].title, musicDirector: trending[reverseIndex].artist,onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(
                              builder:(_) =>SongPlayingPage(
                                  image: trending[reverseIndex].image,
                                  artist: trending[reverseIndex].artist,
                                  songName:trending[reverseIndex].title,
                                songId: trending[reverseIndex].id,),
                            )
                        );
                      },);
                    }
                )
            ),
          ],
        ),
      ),
    );
  }
}

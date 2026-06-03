import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sagatunes/data/mock_artists.dart';
import 'package:sagatunes/pages/songPlayingPage.dart';
import 'package:sagatunes/utils/app_Strings.dart';
import 'package:sagatunes/utils/colors.dart';
import 'package:sagatunes/widgets/MusicCards.dart';
import 'package:sagatunes/widgets/artistGalleryCards.dart';
import 'package:sagatunes/widgets/titleWidget.dart';

import '../data/mock_songs.dart';
import '../widgets/buildCategoryCards.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
      body: Padding(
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
                  itemCount: min(4, song.length),
                  itemBuilder: (context, index){
                    return MusicCards(image: song[index].image, songName: song[index].title, musicDirector: song[index].artist,onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(
                            builder:(_) =>SongPlayingPage(
                                image: song[index].image,
                                artist: song[index].artist,
                                songName:song[index].title),
                          )
                      );
                    },);
                  }
                )
              ),
            SizedBox(
                height: 175,
                child:ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: min(4, song.length-4),
                    itemBuilder: (context, index){
                      final songIndex = index +4;
                      return MusicCards(
                        image: song[songIndex].image,
                        songName: song[songIndex].title,
                        musicDirector: song[songIndex].artist,
                        onTap: (){
                          Navigator.push(context,
                          MaterialPageRoute(
                              builder:(_) =>SongPlayingPage(
                                  image: song[songIndex].image,
                                  artist: song[songIndex].artist,
                                  songName:song[songIndex].title),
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
                    itemCount:song.length,
                    itemBuilder: (context, index){
                      return MusicCards(image: song[index].image, songName: song[index].title, musicDirector: song[index].artist,onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(
                              builder:(_) =>SongPlayingPage(
                                  image: song[index].image,
                                  artist: song[index].artist,
                                  songName:song[index].title),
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
                    itemCount:song.length,
                    itemBuilder: (context, index){
                      final reverseIndex = song.length -1-index;
                      return MusicCards(image: song[reverseIndex].image, songName: song[reverseIndex].title, musicDirector: song[reverseIndex].artist,onTap: (){
                        Navigator.push(context,
                            MaterialPageRoute(
                              builder:(_) =>SongPlayingPage(
                                  image: song[reverseIndex].image,
                                  artist: song[reverseIndex].artist,
                                  songName:song[reverseIndex].title),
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

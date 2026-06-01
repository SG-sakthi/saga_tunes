import 'package:flutter/material.dart';
import 'package:sagatunes/pages/LibrarySubPages/favourites.dart';
import 'package:sagatunes/pages/LibrarySubPages/newPlaylist.dart';
import 'package:sagatunes/utils/colors.dart';
import 'package:sagatunes/widgets/Library_Widgets/category_panel.dart';

import '../widgets/buildCategoryCards.dart';
import 'LibrarySubPages/recentlyPlayed.dart';
class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Icon(
                Icons.music_note_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              const Text(
                "Your Library",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        children: [
          SizedBox(
            height: 25,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  buildCategoryCard(
                    "All"
                  ),
                  buildCategoryCard(
                    "Albums"
                  ),
                  buildCategoryCard("Playlists"),
                  buildCategoryCard("Downloaded"),
                  buildCategoryCard("Genres"),
                  buildCategoryCard("Artists"),

                ],
              ),
            ),
          ),
          CategoryPanel(
            icon:Icons.add_circle_outline_sharp ,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.green,
            Colors.white,
          ],),
          title: "Newplaylist",
            onTap: (){
              Navigator.push(context,MaterialPageRoute(
                builder: (_) => const NewPlayList(),
              ),);
            },
          ),
          CategoryPanel(
              icon:Icons.access_time_rounded,
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue,
                  Colors.white54,
                ],),
              title: "Recently Played",
          onTap: (){
                Navigator.push(context,MaterialPageRoute(
                  builder: (_) => const RecentlyPlayed(),
                ),);
          },
          ),

          CategoryPanel(
              icon:Icons.favorite ,
              gradient:  const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.pink,
              Colors.white54,
            ],),
                title: "Favourites",
            onTap: (){
              Navigator.push(context,MaterialPageRoute(
                builder: (_) => const Favourites(),
              ),);
            },)
        ],
      ),
    );
  }
}

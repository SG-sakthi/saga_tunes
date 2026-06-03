import 'package:flutter/material.dart';
import 'package:sagatunes/data/mock_songs.dart';
import 'package:sagatunes/models/songs.dart';
import 'package:sagatunes/pages/songPlayingPage.dart';
import 'package:sagatunes/widgets/MusicListCards.dart';
import '../utils/colors.dart';
import '../widgets/titleWidget.dart';

class SearchBarPage extends StatefulWidget {
  const SearchBarPage({super.key});
  @override
  State<SearchBarPage> createState() => _SearchBarPageState();
}
class _SearchBarPageState extends State<SearchBarPage>{
  List<Songs> filteredSongs = List.from(song);
  // Create a function to searchSongs
  void searchSongs( String query){
    setState(() {
      filteredSongs = song.where((s){
        return s.title.toLowerCase().contains(query.toLowerCase()) ||
            s.artist.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 12,
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            autofocus: true,
            onChanged: searchSongs,
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              hintText: "Artists, Songs, Playlists...",
              hintStyle: TextStyle(
                color: AppColors.textSecondary,
              ),
              suffixIcon: Icon(
                Icons.mic_none_outlined,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Align(
              alignment: Alignment.centerLeft,
            child: titleWidget("Listen This"),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSongs.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: ListTile(
                    onTap: (){
                      Navigator.push(context,
                          MaterialPageRoute(
                            builder:(_) =>SongPlayingPage(
                                image: song[index].image,
                                artist: song[index].artist,
                                songName:song[index].title),
                          )
                      );
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        filteredSongs[index].image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(filteredSongs[index].title),
                    subtitle: Text(filteredSongs[index].artist),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



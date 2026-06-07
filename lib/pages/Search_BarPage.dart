import 'package:flutter/material.dart';
import 'package:sagatunes/pages/songPlayingPage.dart';
import 'package:sagatunes/services/jiosaavn_service.dart';
import '../models/api_songs.dart';
import '../utils/colors.dart';
import '../widgets/titleWidget.dart';

class SearchBarPage extends StatefulWidget {
  const SearchBarPage({super.key});
  @override
  State<SearchBarPage> createState() => _SearchBarPageState();
}
class _SearchBarPageState extends State<SearchBarPage>{
  List<ApiSongs> songs =[];
  bool isLoading =false;

  @override
  void initState() {
    super.initState();
    loadDefaultSongs();
  }

  Future<void> loadDefaultSongs() async {
    try {
      final results = await JioSaavnService.searchSongs("Tamil");

      setState(() {
        songs = results;
      });
    } catch (e) {
      print(e);
    }
  }
  // Create a function to searchSongs
 Future<void>searchSongs(String query) async{
   if(query.isEmpty){
     setState(() {
       songs =[];
     });
     return;
   }
   setState(() {
     isLoading =true;
   });
   try {
     final results = await JioSaavnService.searchSongs(query);
     setState(() {
       songs =results;
     });
   }catch(e){
     print(e);
   }


   setState(() {
     isLoading =false;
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
              itemCount: songs.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: ListTile(
                    onTap: (){
                      print("Selected Song ID: ${songs[index].id}");
                      Navigator.push(context,
                          MaterialPageRoute(
                            builder:(_) =>SongPlayingPage(
                                image: songs[index].image,
                                artist: songs[index].artist,
                                songName:songs[index].title,
                                songId : songs[index].id),

                          )
                      );
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(
                        songs[index].image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      )
                    ),
                    title: Text(songs[index].title),
                    subtitle: Text(songs[index].artist),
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



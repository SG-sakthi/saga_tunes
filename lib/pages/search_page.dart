import 'package:flutter/material.dart';
import 'package:sagatunes/data/mock_artists.dart';
import 'package:sagatunes/pages/Search_BarPage.dart';
import 'package:sagatunes/widgets/searchPageCards.dart';
import '../data/category.dart';
import '../utils/colors.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              Icon(
                Icons.music_note_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              const Text(
                "Search",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ListView(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SearchBarPage(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                height: 45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  color: AppColors.surface,
                ),
                child:  Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.search_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      SizedBox(width: 10,),
                      Text("Artists, Songs, Playlist . . .",
                        style: TextStyle(
                          color: AppColors.textSecondary
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.mic_none_outlined,
                        color: AppColors.textSecondary,
                        size: 20,
                      )
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20,),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: artists.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 0,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                return SearchPageCards(
                  title: searchCategory[index].searchTitle,
                  image: searchCategory[index].titleBG,
                );

              },
            ),
          ],
        ),
      )
    );
  }
}

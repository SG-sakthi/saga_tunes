import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sagatunes/utils/colors.dart';
class ArtistCards extends StatelessWidget {
  final String artistImage;
  final String artistName;

  const ArtistCards(
      {super.key,
        required this.artistImage,
        required this.artistName
      });

  @override
  Widget build(BuildContext context) {
    String displayName = artistName.contains(' ') ? artistName.replaceFirst(' ', '\n') :artistName;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: SizedBox(
        width: 120,
        height: 120,
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(3),
          child: Stack(
            children: [Image.asset(
              artistImage,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
              Positioned(
                bottom: 4,
                  left: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      RichText(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          children: [
                            TextSpan(
                            text:displayName[0],
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                            ),
                            TextSpan(
                              text: displayName.substring(1),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              )
                            )
                            ]
                          ),
                        ),
                    ],
                  ),
                  )
          ]
          ),
        ),
      ),
    );
  }
}

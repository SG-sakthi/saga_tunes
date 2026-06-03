import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:sagatunes/utils/colors.dart';
class SongPlayingPage extends StatelessWidget {
  final String image;
  final String songName;
  final String artist;

  const SongPlayingPage({
    super.key,
    required this.image,
    required this.artist,
    required this.songName
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: 
      Stack(
        fit: StackFit.expand,
        children:[
          Image.asset(
            image,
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

          SafeArea(child: Column(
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
                  songName,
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
                child: Image.asset(
                  image,
                  width: 400,
                  height: 400,
                  fit: BoxFit.cover,
                  
                ),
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
                              text: songName,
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
                            artist,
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
              const Slider(
                value: 0.4,
                onChanged: null,
              ),
              Padding(padding: const EdgeInsetsGeometry.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("1:25",style: TextStyle(color: AppColors.textSecondary),),
                  Text("3:20",style: TextStyle(color: AppColors.textSecondary),)
                ],
              ),
              ),
              Padding(padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: (){}, icon: Icon(Icons.skip_previous_outlined),iconSize: 30,),
                  IconButton(onPressed: (){}, icon: Icon(Icons.play_circle),iconSize: 45,),
                  IconButton(onPressed: (){}, icon: Icon(Icons.skip_next_outlined),iconSize: 30,),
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

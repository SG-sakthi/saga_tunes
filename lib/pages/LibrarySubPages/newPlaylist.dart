
import 'package:flutter/material.dart';

class NewPlayList extends StatelessWidget {
  const NewPlayList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Text("newPlaylist"),
      ),
    );
  }
}

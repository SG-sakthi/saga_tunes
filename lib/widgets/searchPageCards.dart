import 'package:flutter/material.dart';

class SearchPageCards extends StatelessWidget {
  final String title;
  final String image;

  const SearchPageCards({
    super.key,
    required this.title,
    required this.image,

  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsetsGeometry.symmetric(horizontal: 15,),
    child: SizedBox(
      height: 220,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(5),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              image,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            Center(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),
              ),
            )
          ],
        ),
      ),
    ),
    );
  }
}

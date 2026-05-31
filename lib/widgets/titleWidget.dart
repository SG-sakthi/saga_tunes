import 'package:flutter/cupertino.dart';

Widget titleWidget(String sectionTitle){
  return Padding(
    padding:  EdgeInsets.all( 8.0),
    child:  Text(
      sectionTitle,
      style: TextStyle(
        fontSize: 23,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
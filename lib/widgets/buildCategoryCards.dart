import 'package:flutter/material.dart';
import '../utils/colors.dart';

Widget buildCategoryCard(String title) {
  return Container(
    margin: const EdgeInsets.only(right: 10),
    padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 10),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(3),
    ),
    child: Text(
      title,
      style: const TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.w500,
        fontSize: 10
      ),
    ),
  );
}
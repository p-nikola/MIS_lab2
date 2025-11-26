import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      color: const Color(0xFFF2D3C6), 
      elevation: 3,                   
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Colors.black12, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12), 
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            category.thumbnail,
            width: 90,   
            height: 90,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          category.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          category.description,
          maxLines: 3,                       
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.black87, height: 1.3),
        ),
      ),
    );
  }
}
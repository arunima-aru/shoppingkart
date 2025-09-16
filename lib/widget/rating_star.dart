import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  final double rating; 
  final double size ;

  const RatingStars({required this.rating, super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        final isFilled = index < rating.floor(); 
        return Icon(
          Icons.star,
          color: isFilled ? Colors.green : Colors.grey.shade300,
          size: size,
        );
      }),
    );
  }
}
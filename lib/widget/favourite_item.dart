import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/constants/color.dart';

import '../provider/favourite_item_provider.dart';

class FavouriteItem extends ConsumerWidget {
  
  
  final int productId;
  const FavouriteItem({super.key, required this.productId});


  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final isLiked = ref.watch(favouriteProvider(productId));

    return GestureDetector(
       onTap: () => ref.read(favouriteProvider(productId).notifier).state = !isLiked,

      child: Container(
        height: 27,
        width: 27,
        decoration: BoxDecoration(
          shape: BoxShape.circle, 
          color: Colors.white,
          boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.2), // Shadow color
          spreadRadius: 2, // How wide the shadow spreads
          blurRadius: 2,   // Softness of the shadow
          // Horizontal & vertical offset
        ),
      ],
      
        ),
        child: Center(
          child: Icon(Icons.favorite,color: isLiked?Colors.red:greyColor,),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/constants/color.dart';
import 'package:shopping_cart/model/product_list_model.dart';
import 'package:shopping_cart/repositories/product_repository.dart';
import 'package:shopping_cart/view/product/product_detail_view.dart';
import 'package:shopping_cart/widget/favourite_item.dart';

import '../../constants/style.dart';
import '../../provider/product_provider.dart';
import '../../widget/rating_star.dart';

class ProductView extends ConsumerWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync = ref.watch(productListProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Dresses"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: productAsync.when(
          data: (Products) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "${Products.length} Found",
                    style: AppTextStyles.textStyle_600_14.copyWith(
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 14),
                Expanded(
                  child: GridView.builder(
                    shrinkWrap: true,

                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      final product = Products[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductDetailView(product: product),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  height: 120,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: creamColor,
                                  ),
                                  child: Center(
                                    child: Hero(
                                      tag: 'product-image-${product.id}',
                                      child: Image.network(
                                        product.image,
                                        height: 80,
                                        width: 80,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: FavouriteItem(productId: product.id,),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product.title,
                              style: AppTextStyles.textStyle_500_14,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "\$${product.price.toString()}",

                              style: AppTextStyles.textStyle_600_14.copyWith(
                                color: Colors.black,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            RatingStars(rating: product.rating.rate,size: 10,),
                          ],
                        ),
                      );
                    },
                    itemCount: Products.length,
                  ),
                ),
              ],
            ),
          ),
          loading: () => Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text("Error : $error" )),
          
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rating_summary/rating_summary.dart';
import 'package:shopping_cart/constants/color.dart';
import 'package:shopping_cart/model/cart_item_detail.dart';
import 'package:shopping_cart/model/product_list_model.dart';
import 'package:shopping_cart/provider/cart/selection_notifier_provider.dart';
import 'package:shopping_cart/view/cart/cart_view.dart';
import 'package:shopping_cart/widget/expandable_divider.dart';
import 'package:shopping_cart/widget/favourite_item.dart';

import '../../constants/style.dart';
import '../../provider/cart/cart_repository_provider.dart';
import '../../widget/rating_star.dart';

class ProductDetailView extends ConsumerWidget {
  final Product product;
  const ProductDetailView({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Get the selected color and size
    final selectionState = ref.watch(selectionProvider);
    //final selectedSize = ref.watch(selectedSizeProvider);
    return Scaffold(
      body: Stack(
        // fit: StackFit.expand,
        children: [
          Hero(
            tag: 'product-image-${product.id}',
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 400,
                  color: creamColor,
                  padding: const EdgeInsets.all(16),
                  child: Image.network(product.image, fit: BoxFit.contain),
                ),
                Positioned(
                  top: 40,
                  right: 20,
                  child: FavouriteItem(productId: product.id),
                ),
              ],
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: .5,
            minChildSize: .5,
            maxChildSize: .8,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),

                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      children: [
                        SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.textStyle_700_14.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            Text(
                              "\$${product.price.toString()}",

                              style: AppTextStyles.textStyle_600_14.copyWith(
                                color: Colors.black,
                                fontSize: 26,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            RatingStars(rating: product.rating.rate, size: 25),
                            SizedBox(width: 4),
                            Text("(${product.rating.count})"),
                          ],
                        ),
                        SizedBox(height: 16),
                        Divider(thickness: 1, height: 1, color: grey1Color),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  "Color",
                                  style: AppTextStyles.textStyle_500_14
                                      .copyWith(color: ashColor),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    ...colorOptions.entries.map((entry) {
                                      final name = entry.key;
                                      final color = entry.value;
                                      final isSelected =
                                          selectionState.color == name;

                                      return GestureDetector(
                                        onTap: () => ref
                                            .read(selectionProvider.notifier)
                                            .selectColor(name),
                                        child: Container(
                                          height: 25,
                                          width: 25,
                                          margin: const EdgeInsets.only(
                                            right: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: color,
                                            boxShadow: isSelected
                                                ? [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(
                                                            0.2,
                                                          ), // Shadow color
                                                      spreadRadius:
                                                          1, // How wide the shadow spreads
                                                      blurRadius:
                                                          2, // How soft the shadow is
                                                      offset: Offset(
                                                        0,
                                                        2,
                                                      ), // Position of the shadow (x, y)
                                                    ),
                                                  ]
                                                : null,
                                            border: isSelected
                                                ? Border.all(
                                                    color: Colors.white,
                                                    width: 2,
                                                  )
                                                : null,
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  "Size",
                                  style: AppTextStyles.textStyle_500_14
                                      .copyWith(color: ashColor),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    ...sizeOptions.entries.map((entry) {
                                      final sizeName = entry.key;
                                      final size = entry.value;
                                      final isSelected =
                                          selectionState.size == sizeName;
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 2,
                                        ),
                                        child: GestureDetector(
                                          onTap: () => ref
                                              .read(selectionProvider.notifier)
                                              .selectSize(sizeName),
                                          child: Container(
                                            height: 25,
                                            width: 25,

                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: greyColor,
                                               boxShadow: isSelected
                                                ? [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(
                                                            0.2,
                                                          ), // Shadow color
                                                      spreadRadius:
                                                          1, // How wide the shadow spreads
                                                      blurRadius:
                                                          2, // How soft the shadow is
                                                      offset: Offset(
                                                        0,
                                                        2,
                                                      ), // Position of the shadow (x, y)
                                                    ),
                                                  ]
                                                : null,
                                              border: isSelected
                                                  ? Border.all(
                                                      color: Colors.white,
                                                      width: 2,
                                                    )
                                                  : null,
                                            ),
                                            child: Center(
                                              child: Text(
                                                size,
                                                style: AppTextStyles
                                                    .textStyle_400_14_roboto
                                                    .copyWith(color: ashColor),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 9),
                        ExpandableDivider(
                          label: "Description",
                          widget: Text(
                            product.description,
                            style: AppTextStyles.textStyle_400_14_roboto
                                .copyWith(fontSize: 18),
                          ),
                        ),
                        SizedBox(height: 9),
                        ExpandableDivider(
                          label: "Reviews",
                          widget: Column(
                            children: [
                              RatingSummary(
                                counter: product.rating.count,
                                average: product.rating.rate,
                                starColor: Colors.green,
                              ),
                              SizedBox(height: 10),
                              SizedBox(
                                height: 200,
                                child: ListView.builder(
                                  itemBuilder: (context, index) {
                                    final review = userReviews[index];
                                    return Column(
                                      children: [
                                        ListTile(
                                          leading: CircleAvatar(
                                            child: Text(
                                              review['username'][0]
                                                  .toUpperCase(),
                                            ),
                                          ),
                                          title: Text(
                                            review['username'],
                                            style:
                                                AppTextStyles.textStyle_600_14,
                                          ),
                                          subtitle: RatingStars(
                                            rating: review['rating'],
                                            size: 10,
                                          ),
                                          trailing: Text(
                                            '${review['time']}',
                                            style: AppTextStyles
                                                .textStyle_400_14_roboto
                                                .copyWith(color: greyColor),
                                          ),
                                        ),
                                        Text(
                                          review['comment'],
                                          style: AppTextStyles
                                              .textStyle_400_14_roboto,
                                        ),
                                      ],
                                    );
                                  },
                                  itemCount: userReviews.length,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 9),
                        Divider(thickness: 1, height: 1, color: grey1Color),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: () {
                final selectedColor = selectionState.color;
                final selectedSize = selectionState.size;

                if (selectedColor == null ||
                    selectedColor.isEmpty ||
                    selectedSize == null ||
                    selectedSize.isEmpty) {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Selection Required'),
                      content: Text(
                        'Please select both color and size before adding to cart.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('OK'),
                        ),
                      ],
                    ),
                  );
                  return;
                }

                final cartItem = CartItemDetail(
                  color: selectionState.color ?? '',
                  size: selectionState.size ?? '',
                  productId: product.id,
                  quantity: 1,
                  title: product.title,
                  imageUrl: product.image,
                  price: product.price,
                ); // Add to cart via Riverpod
                ref.read(cartViewModelProvider.notifier).addItem(cartItem);

                // Navigate to CartView (which reads from provider)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartView()),
                );
              },

              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 15),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_cart, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            "Add To Cart",
                            style: AppTextStyles.textStyle_600_14.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      height: 3,
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final List<Map<String, dynamic>> userReviews = [
  {
    'username': 'tech_guru_91',
    'rating': 4.5,
    'comment': 'Great product! The build quality exceeded my expectations.',
    'time': '5m ago',
  },
  {
    'username': 'shopaholic_23',
    'rating': 3.0,
    'comment': 'Decent for the price, but delivery was delayed.',
    'time': '9m ago',
  },
  {
    'username': 'minimalist_mike',
    'rating': 5.0,
    'comment': 'Exactly what I needed. Clean design and works flawlessly.',
    'time': '4m ago',
  },
  {
    'username': 'curious_cat',
    'rating': 2.5,
    'comment': 'Not as described. Colors were slightly off.',
    'time': '8m ago',
  },
  {
    'username': 'eco_lover',
    'rating': 4.0,
    'comment': 'Packaging was eco-friendly. Product is solid.',
    'time': '5m ago',
  },
];
final Map<String, Color> colorOptions = {
  "Cream": creamColor,
  "Black": Colors.black,
  "Red": Colors.red,
};
final Map<String, String> sizeOptions = {
  "small": "S",
  "medium": "M",
  "large": "L",
};

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/constants/color.dart';
import 'package:shopping_cart/model/cart_item_detail.dart';
import 'package:shopping_cart/provider/cart/cart_repository_provider.dart';
import 'package:shopping_cart/view/checkOut/check_out_view.dart';

import '../../constants/style.dart';
import 'widget/bottomsheet.dart';

class CartView extends ConsumerStatefulWidget {
  const CartView({super.key});
  @override
  ConsumerState<CartView> createState() => _CartViewState();
}

class _CartViewState extends ConsumerState<CartView> {
  @override
  Widget build(BuildContext context) {
    final cartItems = ref.watch(cartViewModelProvider);
    final cartNotifier = ref.read(cartViewModelProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final item = cartItems[index];
                String getItemKey(CartItemDetail item) =>
                    '${item.productId}_${item.color}_${item.size}';

                final key = getItemKey(item);
                final selectedKeys = ref.watch(selectedItemsProvider);
                final isSelected = selectedKeys.contains(key);

                final selectedNotifier = ref.read(
                  selectedItemsProvider.notifier,
                );

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          // How wide the shadow spreads
                          blurRadius: 1, // Softness of the shadow
                          // Position: x, y
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              bottomLeft: Radius.circular(12),
                            ),
                            color: grey1Color,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.network(
                                item.imageUrl,
                                height: 100,
                                width: 100,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: AppTextStyles.textStyle_700_14,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Checkbox(
                                    value: isSelected,
                                    onChanged: (bool? value) {
                                      ref
                                          .read(selectedItemsProvider.notifier)
                                          .toggle(key);

                                      if (value == true) {
                                        showModalBottomSheet(
                                          context: context,
                                          builder: (_) => CartItemBottomSheet(
                                            item: item,
                                            buttonText: "Proceed to Checkout",

                                            onProceed: () {
                                              Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      CheckOutView(item),
                                                ),
                                              );
                                            },
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                              Text(
                                "\$${item.price.toString()}",
                                style: AppTextStyles.textStyle_700_14.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Row(
                                  children: [
                                    Text(
                                      "Size: ${item.size} |  Color :${item.color}",
                                      style: AppTextStyles
                                          .textStyle_400_14_roboto
                                          .copyWith(
                                            color: greyColor,
                                            fontSize: 10,
                                          ),
                                    ),

                                    SizedBox(width: 4),
                                    Spacer(),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: greyColor),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        child: Row(
                                          children: [
                                            GestureDetector(
                                              child: Icon(
                                                Icons.remove,
                                                color: darkGreyColor,
                                                size: 14,
                                              ),
                                              onTap: () {
                                                if (item.quantity > 1) {
                                                  ref
                                                      .read(
                                                        cartViewModelProvider
                                                            .notifier,
                                                      )
                                                      .updateQuantity(
                                                        item.productId,
                                                        item.color,
                                                        item.size,
                                                        item.quantity - 1,
                                                      );
                                                } else {
                                                  ref
                                                      .read(
                                                        cartViewModelProvider
                                                            .notifier,
                                                      )
                                                      .removeItem(
                                                        item.productId,
                                                        item.color,
                                                        item.size,
                                                      );
                                                }
                                              },
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              '${item.quantity}',
                                              style: AppTextStyles
                                                  .textStyle_400_14_roboto
                                                  .copyWith(
                                                    color: darkGreyColor,
                                                    fontSize: 16,
                                                  ),
                                            ),
                                            SizedBox(width: 4),
                                            GestureDetector(
                                              child: Icon(
                                                Icons.add,
                                                color: darkGreyColor,
                                                size: 14,
                                              ),
                                              onTap: () {
                                                ref
                                                    .read(
                                                      cartViewModelProvider
                                                          .notifier,
                                                    )
                                                    .updateQuantity(
                                                      item.productId,
                                                      item.color,
                                                      item.size,
                                                      item.quantity + 1,
                                                    );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: cartItems.length,
              separatorBuilder: (context, index) => SizedBox(height: 10),
            ),
          ),
        ],
      ),
    );
  }
}

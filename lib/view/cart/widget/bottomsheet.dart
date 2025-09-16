import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/model/cart_item_detail.dart';

import '../../../constants/color.dart';
import '../../../constants/style.dart';
import '../../../provider/cart/cart_repository_provider.dart';
import '../../checkOut/check_out_view.dart';

class CartItemBottomSheet extends ConsumerWidget {
  final CartItemDetail item;
  final VoidCallback? onProceed;
  final String buttonText;
  final bool isButtonEnabled;

  const CartItemBottomSheet({
    required this.item,
     this.onProceed,
    this.buttonText = "Proceed to Checkout",
    this.isButtonEnabled = true,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartViewModelProvider);
    final selectedKeys = ref.watch(selectedItemsProvider);

    final shippingFee = item.price > 500 ? 0 : 50;

    final selectedItems = cartItems.where(
      (item) => selectedKeys.contains(
        '${item.productId}_${item.color}_${item.size}',
      ),
    ).toList();

    final total = selectedItems.fold(
      0.0,
      (sum, item) => sum + item.price * item.quantity,
    );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow("Product price", "\$$total"),
          SizedBox(height: 10),
          Divider(thickness: 1, height: 1, color: grey1Color),
          SizedBox(height: 10),
          _buildRow("Shipping", "\$$shippingFee"),
          SizedBox(height: 10),
          Divider(thickness: 1, height: 1, color: grey1Color),
          SizedBox(height: 10),
          _buildRow("SubTotal", "\$${total + shippingFee}"),
          SizedBox(height: 10),
          GestureDetector(
            onTap: isButtonEnabled ? onProceed : null,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isButtonEnabled ? Colors.black : grey1Color,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    buttonText,
                    style: AppTextStyles.textStyle_400_14_roboto.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.textStyle_400_14_roboto.copyWith(color: greyColor),
        ),
        Text(value, style: AppTextStyles.textStyle_600_14),
      ],
    );
  }
}
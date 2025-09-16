import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/color.dart';
import '../../../constants/style.dart';
import '../../../model/cart_item_detail.dart';
import '../../../provider/checkOut/check_out_view_provider.dart';
import '../../../widget/app_svg.dart';
import '../../cart/widget/bottomsheet.dart';
import '../check_out_view.dart';

class Payment extends ConsumerWidget {
     final CartItemDetail itemDetail;
  const Payment(this.itemDetail, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(
          "STEP 2",
          style: AppTextStyles.textStyle_400_14_roboto.copyWith(fontSize: 11),
        ),
        Text(
          "Payment",
          style: AppTextStyles.textStyle_600_14.copyWith(fontSize: 20),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(iconNames.length, (index) {
            final isSelected = ref.watch(iconSelectionProvider) == index;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  ref.read(iconSelectionProvider.notifier).select(index);
                },
                child: Container(
                  margin: EdgeInsets.only(right: 8), // optional spacing
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),  ),
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isSelected ? Colors.black : Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(
                            0.2,
                          ), // Shadow color
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: Offset(0, 2), //
                        ),
                      ],
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: index == 2
                              ? MainAxisAlignment
                                    .center // Center icon vertically for third item
                              : MainAxisAlignment
                                    .spaceEvenly, // Space icon + text for others
                  
                          children: [
                            AppSvg(
                              assetName: iconNames[index],
                              color: isSelected ? Colors.white : Colors.grey,
                            ),
                            if (index != iconNames.length - 1)
                              Text(
                                iconString[index], // Replace with your actual label
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                  fontSize: 12,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        SizedBox(height: 25,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Choose your code", style: AppTextStyles.textStyle_600_14),
            Text(
              "Add new+",
              style: AppTextStyles.textStyle_600_14.copyWith(
                fontSize: 12,
                color: Colors.red,
              ),
            ),
          ],
        ),
        CarouselSlider(
          items: [
            AppSvg(assetName: 'img_atm_card.svg'),
            AppSvg(assetName: 'img_atm_card.svg'),
            AppSvg(assetName: 'img_atm_card.svg'),
          ],
          options: CarouselOptions(
            height: 200,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.8,
            aspectRatio: 16 / 9,
            autoPlayInterval: Duration(seconds: 3),
          ),
        ),
        Text(
          "or check out with",
          style: AppTextStyles.textStyle_400_14_roboto.copyWith(fontSize: 12),
        ),
        SizedBox(height: 20,),
        Row(
          children: List.generate(paymentIcons.length, (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () {
                     showModalBottomSheet(
                                          context: context,
                                          builder: (_) => CartItemBottomSheet(
                                            item: itemDetail,
                                            buttonText: "Place my order",

                                            onProceed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      CheckOutView(itemDetail),
                                                ),
                                              );
                                            },
                                          ),
                                        );
                },
                child: Container(
                  height: 34,
                  margin: EdgeInsets.only(
                    right: 8,
                  ), // optional spacing between icons
                  decoration: BoxDecoration(
                    border: Border.all(color: greyColor),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: AppSvg(
                      assetName: paymentIcons[index],
                    ),
                  ), // assuming you renamed to `name`
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

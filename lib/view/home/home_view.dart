import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shopping_cart/constants/color.dart';
import 'package:shopping_cart/constants/style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shopping_cart/provider/product_provider.dart';
import 'package:shopping_cart/view/product/product_view.dart';

import '../../provider/splash_provider.dart';

final List<Map<String, dynamic>> items = [
  {'icon': "assets/images/ic_women.svg", 'label': 'Women'},
  {'icon': "assets/images/ic_men.svg", 'label': 'Men'},
  {'icon': "assets/images/ic_accessories.svg", 'label': 'Accessories'},
  {'icon': "assets/images/ic_beauty.svg", 'label': 'Beauty'},
];

class HomeView extends ConsumerWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync = ref.watch(productListProvider);
    final splashItems = ref.watch(splashItemsProvider);
    final currentIndex = ref.watch(carouselIndexProvider);
    final selectedIndex = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Germstore"),centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: Image.asset("assets/images/menus.png"),
            onPressed: () {},
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text('Drawer Header'),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(title: Text('Home'), onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,),
          child: productAsync.when(
            data: (products) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(items.length, (index) {
                    final item = items[index];
                    final isSelected = selectedIndex == index;

                    return GestureDetector(
                      onTap: () {
                        ref.read(selectedCategoryProvider.notifier).state =
                            index;
                      },
                      child: Column(
                        children: [
                          Container(
                            decoration: isSelected
                                ? BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: blackColor),
                                  )
                                : null,
                            child: Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected ? blackColor : grey2Color,
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.white
                                      : grey2Color, // Outline color
                                  width: 4, // Outline thickness
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  height: 20,
                                  width: 20,

                                  item['icon'] ?? "",

                                  allowDrawingOutsideViewBox: true,
                                  colorFilter: ColorFilter.mode(
                                    isSelected
                                        ? Colors.white
                                        : greyColor, // or any color logic
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Text(item['label'] ?? '',style: AppTextStyles.textStyle_400_14_roboto.copyWith(color: isSelected?greyColor:blackColor),),
                        ],
                      ),
                    );
                  }),
                ),

               SizedBox(height: 20,),

                CarouselSlider.builder(
                  itemCount: splashItems.length,
                  itemBuilder: (context, index, _) {
                    final item = splashItems[index];
                    return Column(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                item.image,
                                width: double.infinity,
                                //  height: 180,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 16,
                              right: 16,
                              child: Text(
                                item.title,
                                style: AppTextStyles.textStyle_600_14.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                  options: CarouselOptions(
                    autoPlay: true,
                    padEnds: false,
                    viewportFraction: 1,
                    enlargeCenterPage: true,
                    onPageChanged: (index, reason) {
                      ref.read(carouselIndexProvider.notifier).state = index;
                    },
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(splashItems.length, (index) {
                    return Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentIndex == index
                            ? Colors.black
                            : Colors.grey,
                      ),
                    );
                  }),
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Featured Products ",
                      style: AppTextStyles.textStyle_700_14.copyWith(fontSize: 20),
                    ),
                     GestureDetector(
                      onTap: () => {
                        Navigator.push(context, MaterialPageRoute(builder: (_)=>ProductView()))
                      } ,
                       child: Text(
                        "see All ",
                        style: AppTextStyles.textStyle_500_14.copyWith(fontSize: 16,color: greyColor),
                                           ),
                     ),
                  ],
                ),
                SizedBox(height: 15),
                SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: 220,
                          width: 120,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                height: 126,
                                width: 172,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: lightgreyColor,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Image.network(
                                      product.image,
                                      height: 100,
                                      width: 80,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 14),
                              Text(
                                product.title,
                                style: AppTextStyles.textStyle_500_14,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                "\$${product.price.toString()}",
                  
                                style: AppTextStyles.textStyle_600_14
                                    .copyWith(
                                      color: Colors.black,
                                      fontSize: 16,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 12);
                    },
                    itemCount: products.length,
                  ),
                ),
              ],
            ),

            loading: () => Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text("Error: $err")),
          ),
        ),
      ),
    );
  }
}

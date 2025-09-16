import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/spash_model.dart';

final splashItemsProvider = Provider<List<SplashItem>>((ref) => [
  SplashItem(
    title: "New Season.New Vibe",
    subtitle: "Up To 70% off",
    image: "assets/images/bg.png",
  ),
  SplashItem(
    title: "Wardrobe Update",
    subtitle: "The Latest Styles, Just In",
    image: "assets/images/bg.png",
  ),
]);
final carouselIndexProvider = StateProvider<int>((ref) => 0);
final selectedCategoryProvider = StateProvider<int?>((ref) => null);
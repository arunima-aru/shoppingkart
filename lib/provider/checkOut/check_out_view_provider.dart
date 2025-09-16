// Add this provider in your providers file
import 'package:flutter_riverpod/flutter_riverpod.dart';

final currentStepProvider = StateProvider<int>((ref) => 0);
// Add this provider to track if bottom sheet has been shown
final priceSheetShownProvider = StateProvider<bool>((ref) => false);

class IconSelectionNotifier extends StateNotifier<int?> {
  IconSelectionNotifier() : super(null); // null means nothing selected

  void select(int index) {
    state = index;
  }
}

final iconSelectionProvider =
    StateNotifierProvider<IconSelectionNotifier, int?>((ref) {
  return IconSelectionNotifier();
});
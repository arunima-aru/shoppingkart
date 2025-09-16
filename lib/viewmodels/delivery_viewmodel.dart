import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeliveryViewModel extends StateNotifier<int> {
  DeliveryViewModel() : super(0); // default selected index

  void select(int? index) {
  if (index != null) {
    state = index;
  }
}

}
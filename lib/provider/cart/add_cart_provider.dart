import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../viewmodels/delivery_viewmodel.dart';

final selectedDeliveryProvider =
    StateNotifierProvider<DeliveryViewModel, int>((ref) {
  return DeliveryViewModel();
});



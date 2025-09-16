import 'package:flutter_riverpod/flutter_riverpod.dart';

final favouriteProvider = StateProvider.family<bool, int>((ref, productId) => false);

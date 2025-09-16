import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectionState {
  final String? color;
  final String? size;

  const SelectionState({this.color, this.size});

  SelectionState copyWith({String? color, String? size}) {
    return SelectionState(
      color: color ?? this.color,
      size: size ?? this.size,
    );
  }
}

class SelectionNotifier extends StateNotifier<SelectionState> {
  SelectionNotifier() : super(const SelectionState());

  void selectColor(String color) => state = state.copyWith(color: color);
  void selectSize(String size) => state = state.copyWith(size: size);
}

final selectionProvider = StateNotifierProvider<SelectionNotifier, SelectionState>(
  (ref) => SelectionNotifier(),
);
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/models/item_model.dart';

class CartItem {
  final ItemModel item;
  final int quantity;

  CartItem({required this.item, required this.quantity});

  CartItem copyWith({ItemModel? item, int? quantity}) {
    return CartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addToCart(ItemModel item, int qty) {
    final index = state.indexWhere((cart) => cart.item.id == item.id);

    if (index == -1) {
      state = [
        ...state,
        CartItem(item: item, quantity: qty),
      ];
    } else {
      final updated =
          state[index].copyWith(quantity: state[index].quantity + qty);

      state[index] = updated;
      state = [...state];
    }
  }

  void removeFromCart(String id) {
    state = state.where((cart) => cart.item.id != id).toList();
  }

  void clearCart() {
    state = [];
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);

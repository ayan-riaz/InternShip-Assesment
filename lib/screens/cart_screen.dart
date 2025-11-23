import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/provider/cart_provider.dart';
import 'package:internship_asessment/widgets/drawer_widget.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);

    return Scaffold(
      appBar: AppBar(),
      drawer: const DrawerWidget(),
      body: cartItems.isEmpty
          ? Column(
              children: [
                Image.asset("assets/cart1.png"),
                const Center(
                  child: Text("Your cart is empty",style: TextStyle(color: Colors.grey,fontSize: 30),),
                ),
              ],
            )
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (ctx, index) {
                final cart = cartItems[index];

                return Dismissible(
                  key: ValueKey(cart.item.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    ref
                        .read(cartProvider.notifier)
                        .removeFromCart(cart.item.id);
                  },
                  child: ListTile(
                    leading: Image.network(
                      cart.item.imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(cart.item.title),
                    subtitle: Text("Qty: ${cart.quantity}"),
                    trailing: Text(
                        "Rs ${(cart.item.price * cart.quantity).toString()}"),
                  ),
                );
              },
            ),
    );
  }
}

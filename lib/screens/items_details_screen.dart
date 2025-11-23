import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/models/item_model.dart';
import 'package:internship_asessment/provider/cart_provider.dart';
import 'package:internship_asessment/provider/counterprovider.dart';

class ItemsDetailsScreen extends ConsumerStatefulWidget {
  const ItemsDetailsScreen({super.key, required this.items});
  final ItemModel items;

  @override
  ConsumerState<ItemsDetailsScreen> createState() => _ItemsDetailsScreenState();
}

class _ItemsDetailsScreenState extends ConsumerState<ItemsDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final counter = ref.watch(counterProvider);
    final int price = widget.items.price.toInt();
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  widget.items.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.items.title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    " ${price * counter} Rs",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 105, 102, 102),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    if (counter > 0) {
                      ref.read(counterProvider.notifier).state--;
                    }
                  },
                  icon: const Icon(Icons.remove),
                ),
                Text(counter.toString()),
                IconButton(
                  onPressed: () {
                    ref.read(counterProvider.notifier).state++;
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    final qty = counter;
                    if (qty == 0) return;
                    ref
                        .read(cartProvider.notifier)
                        .addToCart(widget.items, qty);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("${widget.items.title} added to cart")),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text("Add to Cart"),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.favorite_border,
                    size: 30,
                  ),
                  style: IconButton.styleFrom(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

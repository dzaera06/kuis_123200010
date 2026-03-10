import 'package:flutter/material.dart';
import '../models/product_model.dart';

class DetailPage extends StatelessWidget {
  final Product product;

  const DetailPage({super.key, required this.product});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite,
              color: product.isFavorite ? const Color.fromARGB(255, 54, 244, 165) : Colors.white,
            ),
            onPressed: () {
              setState(() {
                product.isFavorite = !product.isFavorite;
              });
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.image),
            const SizedBox(height: 20),
            Text(product.name),
            Text("Rating: ${product.rating}"),
            Text("Price: IDR ${product.price}"),
            const SizedBox(height: 10),
            Text(product.category),
            const SizedBox(height: 10),
            Text(product.description),
          ],
        ),
      ),
    );
  }
}

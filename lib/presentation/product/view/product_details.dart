
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/product_model.dart';
import '../view_models/product_controller.dart';


class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel product = Get.arguments;
    final controller = Get.find<ProductController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          Obx(() => IconButton(
            icon: Icon(
              controller.isFavourite(product.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              controller.toggleFavourite(product.id);
            },
          ))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Image.network(
                  product.image,
                  height: 350,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                product.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "\$${product.price}",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import 'package:statless/providers/products_provider.dart';
import 'package:statless/widgets/status_views.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('details.title'))),
      body: Consumer<ProductsProvider>(
        builder: (context, provider, child) {
          //1. error
          if (provider.detailsError != null) {
            return ErrorView(
              message: context.tr(provider.detailsError!),
              onRetry: () => provider.loadProduct(productId),
            );
          }

          //2. loading, the product is not here yet
          final product = provider.selectedProduct;
          if (product == null) {
            return const Center(child: CircularProgressIndicator());
          }

          //3. success
          return ListView(
            children: [
              Image.network(
                product.thumbnail,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  height: 300,
                  child: Center(child: Icon(Icons.broken_image)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    Text(product.description),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

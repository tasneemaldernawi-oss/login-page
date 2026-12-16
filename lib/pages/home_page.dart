import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import 'package:statless/pages/product_details.dart';
import 'package:statless/pages/settings_page.dart';
import 'package:statless/providers/products_provider.dart';
import 'package:statless/widgets/product_card.dart';
import 'package:statless/widgets/status_views.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('home.title')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      //only this part rebuilds when the products change
      body: Consumer<ProductsProvider>(
        builder: (context, provider, child) {
          final products = provider.products;

          //1. loading
          if (provider.isLoading && products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          //2. error
          if (provider.error != null) {
            return ErrorView(
              message: context.tr(provider.error!),
              onRetry: provider.loadProducts,
            );
          }

          //3. empty
          if (products.isEmpty) {
            return EmptyView(
              message: context.tr('home.empty'),
              onRetry: provider.loadProducts,
            );
          }

          //4. success (pull down to refresh)
          return RefreshIndicator(
            onRefresh: provider.loadProducts,
            child: GridView.builder(
              padding: const EdgeInsets.all(8),

              //number of items to build
              itemCount: products.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.65,
              ),

              //flutter calls for each card / index is the card number
              itemBuilder: (context, index) {
                final product = products[index];

                return GestureDetector(
                  onTap: () {
                    //start the download, then open the page
                    context.read<ProductsProvider>().loadProduct(product.id);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailsPage(productId: product.id),
                      ),
                    );
                  },
                  child: ProductCard(
                    title: product.title,
                    price: product.price,
                    imageUrl: product.thumbnail,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

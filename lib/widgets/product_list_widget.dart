import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ProductListWidget extends StatelessWidget {
  final String apiUrl;

  const ProductListWidget({super.key, required this.apiUrl});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: ApiService.getProducts(apiUrl),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xffc10a81)),
          );
        }
        final products = snapshot.data!;
        return ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: Image.network(product['thumbnail'], width: 50),
                title: Text(product['title']),
                subtitle: Text("\$${product['price']}"),
              ),
            );
          },
        );
      },
    );
  }
}

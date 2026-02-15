import 'package:clean_arch/domain/entities/product.dart';
import 'package:flutter/material.dart';
import '../domain/usecases/get_products.dart';

class ProductListPage extends StatelessWidget {
  final GetProducts getProducts;

  const ProductListPage({super.key, required this.getProducts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: FutureBuilder<List<Product>>(
        future: getProducts(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final products = snapshot.data!;
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, index) {
              final p = products[index];
              return ListTile(title: Text(p.name));
            },
          );
        },
      ),
    );
  }
}

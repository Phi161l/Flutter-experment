import 'package:flutter/material.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/get_products.dart';
import 'presentation/product_list_page.dart';

void main() {
  final repository = ProductRepositoryImpl();
  final getProducts = GetProducts(repository);

  runApp(MyApp(getProducts: getProducts));
}

class MyApp extends StatelessWidget {
  final GetProducts getProducts;

  const MyApp({super.key, required this.getProducts});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProductListPage(getProducts: getProducts),
    );
  }
}

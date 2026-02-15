import 'package:clean_arch/domain/entities/product.dart';
import 'package:clean_arch/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository{
  @override
Future<List<Product>> getProducts() async {
    // fake data
    return [
      Product(id: "1", name: "Phone"),
      Product(id: "2", name: "Laptop"),
      Product(id: "3", name: "Tablet"),
    ];
  }

}
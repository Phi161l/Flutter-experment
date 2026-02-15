import 'package:clean_arch/domain/entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
} 
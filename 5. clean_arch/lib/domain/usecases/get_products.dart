import 'package:clean_arch/domain/entities/product.dart';
import 'package:clean_arch/domain/repositories/product_repository.dart';

class GetProducts {
  final ProductRepository  repository;

  GetProducts(this.repository);

  Future<List<Product>> call() {
    return repository.getProducts();
  }
}
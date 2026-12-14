
abstract class ProductDetailEvent {}

class ProductDetailInitialize extends ProductDetailEvent {
  final int id;
  ProductDetailInitialize({required this.id});
}
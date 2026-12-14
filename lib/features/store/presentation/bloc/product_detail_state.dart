import 'package:aula01/features/store/domain/entities/product.dart';

sealed class ProductDetailState {}

class ProductDetailLoading extends ProductDetailState {}

class ProductDetailSuccess extends ProductDetailState {
  final Product product;
  ProductDetailSuccess({
    required this.product
  });
}

class ProductDetailFailure extends ProductDetailState {
  final String msg;
  ProductDetailFailure({
    required this.msg,
  });
}
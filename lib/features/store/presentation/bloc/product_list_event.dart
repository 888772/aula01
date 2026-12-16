

sealed class ProductListEvent {}

class ProductListInitialize extends ProductListEvent {}

class ProductListSearch extends ProductListEvent {
  final String query;
  ProductListSearch({
    required this.query,
  });
}
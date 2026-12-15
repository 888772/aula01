import 'package:aula01/features/store/infra/data/product_repository.dart';
import 'package:aula01/features/store/domain/entities/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_detail_event.dart';
import 'product_detail_state.dart';


class ProductDetailBloc
    extends Bloc<ProductDetailEvent, ProductDetailState> {

  final ProductRepository productRepo = ProductRepository();

  ProductDetailBloc() : super(ProductDetailLoading()) {

    on<ProductDetailInitialize>((event, emit) async {
      await Future.delayed(Duration(seconds: 1));

      Product? dado = await productRepo.findById(event.id);

      if (dado != null) {
        emit(ProductDetailSuccess(product: dado));
      } else {
        emit(ProductDetailFailure(msg: "Sem dados"));
      }
    });
  }
}
import 'package:aula01/features/store/presentation/bloc/product_detail_bloc.dart';
import 'package:aula01/features/store/presentation/bloc/product_detail_event.dart';
import 'package:aula01/features/store/presentation/bloc/product_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailPage extends StatelessWidget {

  final int productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes do Produto', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 101, 35, 255),
        foregroundColor: Colors.white,
      ),
      body: BlocProvider(create: (context) => ProductDetailBloc()..add(ProductDetailInitialize(id: productId)),
        child: BlocBuilder<ProductDetailBloc, ProductDetailState>(
          builder: (context, state) {
            if (state is ProductDetailLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is ProductDetailSuccess) {
              final product = state.product;
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView(padding: EdgeInsets.zero, children: [
                  Image.network(
                    product.imagens.isNotEmpty ? product.imagens[0] : product.urlThumbnail ?? 'https://via.placeholder.com/150',
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                    
                  ),
                  SizedBox(height: 16.0),
                  Text(
                    product.nome,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    'Categoria: ${product.categoria}',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8.0),
                  Row(
                      spacing: 10,
                      children: [
                        Text('PREÇO: R\$ ${product.preco}', style: TextStyle(fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 93, 0, 255), fontSize: 20)),
                        SizedBox(width: 50.0),
                        Icon(Icons.star, color: Colors.yellow),
                        Text('${product.avaliacao}'),
                      ],
                    ),
                  SizedBox(height: 16.0),
                  Text(
                    'Descrição:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    product.description,
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 16.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Garantia: ${product.garantia}',
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 8.0),
                      Text(
                        'Status: ${product.status}',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.0),
                  Text('Avaliações', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: product.reviews.length,
                      itemBuilder: (context, index) {
                        final review = product.reviews[index];
                        return Column(
                          children: [
                            ListTile(
                              title: Text(review.reviewerName),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(review.reviewerEmail),
                                  Text(review.date),
                                  Text(review.comment),
                                  Row(
                                    children: List.generate(
                                      review.rating,
                                      (index) => Icon(Icons.star, color: Colors.amber),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  ),
                ]),
              );
            } else if (state is ProductDetailFailure) {
              return ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.error, color: Colors.red, size: 48),
                        SizedBox(height: 16.0),
                        Text('Erro ao carregar detalhes do produto'),
                        IconButton(
                          icon: Icon(Icons.refresh),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailPage(productId: productId),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else {
              return Container();
            }
          },
        ),
      ),
    );
  }
}
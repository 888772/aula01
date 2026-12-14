class Product {
  final int id;
  final String nome;
  final double preco;
  final String categoria;
  final double avaliacao;
  final String urlThumbnail;
  final String description;
  final String garantia;
  final String status;
  final List<String> imagens;
  final List<Review> reviews;


  Product({
    required this.id,
    required this.nome,
    required this.preco,
    required this.categoria,
    required this.avaliacao,
    required this.urlThumbnail,
    required this.description,
    required this.garantia,
    required this.status,
    required this.imagens,
    required this.reviews,
  });

  // factory Product.fromJson(Map<String, dynamic> json){
  //   final id = json['id'] as int;
  //   // return Product(id: id, nome: nome, preco: preco, categoria: categoria, avaliacao: avaliacao, UrlImagem: UrlImagem)
  // }

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    nome: json['title'],
    preco: json['price'],
    categoria: json['category'],
    avaliacao: json['rating'],
    description: json['description'],
    garantia: json['warrantyInformation'],
    status: json['availabilityStatus'],
    urlThumbnail: json['thumbnail'],
    imagens: List<String>.from(json['images'].map((image) => image.toString())),
    reviews: (json['reviews'] as List).map((review) => Review.fromJson(review)).toList(),
  );

}

class Review {
  final int rating;
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;

  Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      rating: json['rating'],
      comment: json['comment'],
      date: json['date'],
      reviewerName: json['reviewerName'],
      reviewerEmail: json['reviewerEmail'],
    );
  }
}
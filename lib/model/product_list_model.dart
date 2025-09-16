class Product {
  final int id;
  final String title;
  final String description;
  final String image;
  final double price;
  Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.price,
       required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    image: json['image'],
    price: (json['price'] as num).toDouble(),
     rating: Rating.fromJson(json["rating"]),
  );
}
class Rating {
    double rate;
    int count;

    Rating({
        required this.rate,
        required this.count,
    });

    factory Rating.fromJson(Map<String, dynamic> json) => Rating(
        rate: json["rate"]?.toDouble(),
        count: json["count"],
    );

    Map<String, dynamic> toJson() => {
        "rate": rate,
        "count": count,
    };
}
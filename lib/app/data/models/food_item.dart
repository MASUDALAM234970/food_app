class FoodItem {
  final String id;
  final String name;
  final String description;
  final String image;
  final double rating;
  final double price;
  final String category;
  final int deliveryTime; // in minutes
 // final List <FoodDetails> relatedItems;
  bool isFavorite;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.rating,
    required this.deliveryTime,
    required this.price,
    required this.category,
    this.isFavorite = false,
  });
}


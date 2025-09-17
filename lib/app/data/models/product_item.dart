class ToppingModel {
  final String name;
  final String image;
  final double price;
  bool isSelected;

  ToppingModel({
    required this.name,
    required this.image,
    required this.price,
    this.isSelected = false,
  });
}

class SideOptionModel {
  final String name;
  final String image;
  final double price;
  bool isSelected;

  SideOptionModel({
    required this.name,
    required this.image,
    required this.price,
    this.isSelected = false,
  });
}
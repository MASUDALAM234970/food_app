import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:scroll_snap_list/scroll_snap_list.dart';

class Product {
  final String imagePath;
  final String title;
  final double cost;
  final int reviewCount;

  Product(this.imagePath, this.title, this.cost, this.reviewCount);
}

class Toppings extends StatelessWidget {
  const Toppings({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<Product> productList = [
      Product('assets/food_icon/1.png', 'Black Chair', 90, 15),
      Product('assets/images/blue_sofa.jpg', 'Awesome Sofa', 100, 10),
      Product('assets/images/copper_lamp.jpg', 'Copper Lamp', 10, 25),
      Product('assets/images/orange_lamp.jpg', 'Orange Lamp', 9, 50),
      Product('assets/images/pink_chair.jpg', 'Comfortable Chair', 15, 5),
      Product('assets/images/white_chair.jpg', 'Simple Chair', 20, 7),
      Product('assets/images/white_lamp.jpg', 'Nice Lamp', 14, 10),
      Product('assets/images/yellow_planter.jpg', 'Awesome Planter', 9, 25),
      Product('assets/images/white_sofa.jpg', 'Blue & white Sofa', 50, 43),
      Product('assets/images/white_planter.jpg', 'White Planter', 5, 25),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Listview with Snapping Effect"),
      ),
      body: SizedBox(
        height: 250.h,
        child: ScrollSnapList(
          itemBuilder: (context, index) => _buildListItem(context, index, productList),
          itemCount: productList.length,
          itemSize: 150.w, // Responsive item size
          onItemFocus: (index) {},
          dynamicItemSize: true,
        ),
      ),
    );
  }

  Widget _buildListItem(BuildContext context, int index, List<Product> productList) {
    Product product = productList[index];
    return SizedBox(
      width: 150.w,
      height: 300.h,
      child: Card(
        elevation: 12,
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          child: Column(
            children: [
              Image.asset(
                product.imagePath,
                fit: BoxFit.cover,
                width: 150.w,
                height: 180.h,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                product.title,
                style: const TextStyle(fontSize: 15),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${product.cost}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${product.reviewCount} Reviews',
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

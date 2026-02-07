import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/ui/core/app_assets.dart';
import 'package:untitled2/ui/core/app_colors.dart';
import '../../provider/provider_cart.dart';
import '../core/products.dart';
import './cart_screen.dart';

class CatalogScreen extends StatelessWidget {
  final List<Product> products = [
    Product(
      id: '1',
      title: 'Samsung Smart TV',
      image: AppAssets.imageTV,
      price: 25000,
      brand: "Samsung",
    ),
    Product(
      id: '2',
      title: 'Apple Watch',
      image: AppAssets.imageSmartWatch,
      price: 15000,
      brand: "Apple",
    ),
    Product(
      id: '3',
      title: 'Headphones',
      image: AppAssets.imagehead,
      price: 5000,
      brand: "Anker",

    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Image.asset(AppAssets.logo),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart, color: Colors.blue[900]),
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => CartScreen()));
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Consumer<CartProvider>(
                    builder: (context, cart, child) => Text(
                      '${cart.items.length}',
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(

        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (ctx, i) => ProductCard(product: products[i]),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.transparent),
                borderRadius: BorderRadius.circular(15),
                color: AppColors.whiteDark,
              ),

              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(child: Image.asset(product.image)),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.yellow),
              SizedBox(width: 5),
              Text("4.5"),
              SizedBox(width: 5),
              Text("(132 reviews)"),
            ],
          ),

          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'EGP ${product.price}',
                  style: TextStyle(color: Colors.blue[900]),
                ),
              ),
              Spacer(),
              Align(
                alignment: Alignment.bottomRight,
                child: IconButton(
                  icon: Icon(
                    Icons.add_circle,
                    color: Colors.blue[900],
                    size: 30,
                  ),
                  onPressed: () {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).addToCart(product);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تمت الإضافة للسلة'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

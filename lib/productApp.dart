import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_l_2/productCard.dart';

class ProductApp extends StatelessWidget {
  @override
  Widget build(Object context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold (
        appBar: AppBar(title: Text('Товары'),
        centerTitle: true,
        backgroundColor: Colors.amber,
        ),
        body:SingleChildScrollView(
          child: Padding(padding: EdgeInsets.all(16),
        child: Column(
          
          children: [
            Row(
              children: [
                Expanded(child: ProductCard(
                  image: 'images/nike.jpg', 
                  title: 'Nike Air Max', 
                  price: '\$99.99',
                  sale: true,),),
                SizedBox(width: 16),
                Expanded(child: ProductCard(
                  image: 'images/leatherbag.jpg', 
                  title: 'Leather Bag', 
                  price: '\$159.99',),),


              ],
            ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: ProductCard(
                    image: 'images/headphones.jpg', 
                    title: 'Headphones', 
                    price: '\$49.99',
                    sale: true,),),
                  SizedBox(width: 16),
                  Expanded(child: ProductCard(
                    image: 'images/shoes.jpg', 
                    title: 'Shoes', 
                    price: '\$89.99',),),
                 
                ],),

          ],

        )
        )
      )
    ),);
  }
}

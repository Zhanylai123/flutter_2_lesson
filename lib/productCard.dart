import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final bool sale;

  ProductCard({
    required this.image,
    required this.title,
    required this.price,
    this.sale = false,
  });

  @override
  Widget build(BuildContext context) {
    var list = <Widget>[
      Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 120,
                color: Colors.red[300],
                child: Center(child: Text('Image not found')),
              ),
            ),
          ),

          if (sale)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Text(
                  'Sale',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
      SizedBox(height: 10),

      Row(
        children: [
          Flexible(
            child: Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.visible,
            ),
          ),

          Spacer(),
          Text(
            price,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),

      if (title == 'Shoes' || title == 'Nike Air Max')
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 104, 174, 17),
            borderRadius: BorderRadius.circular(8),
          ),

          child: Text(
            'Shoes',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

      if (title == 'Leather Bag')
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 104, 174, 17),
            borderRadius: BorderRadius.circular(8),
          ),

          child: Text(
            'Bags',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

      if (title == 'Headphones')
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 104, 174, 17),
            borderRadius: BorderRadius.circular(8),
          ),

          child: Text(
            'Electronics',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

      SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < 4; i++) ...[
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.star_outlined),
              iconSize: 16,
              color: Colors.amber,
              padding: EdgeInsets.zero,
            ),
          ],
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.star_half),
            iconSize: 16,
            color: Colors.amber,
          ),
        ],
      ),

      //    Row(
      //       mainAxisAlignment: MainAxisAlignment.end,
      //       children: [
      //         IconButton(
      //           onPressed: () {},
      //           icon: Icon(Icons.star_outlined),
      //           iconSize: 20,
      //           color: Colors.amber,

      //         ),
      //         IconButton(
      //           onPressed: () {},
      //           icon: Icon(Icons.star_outlined),
      //           iconSize: 20,
      //            color: Colors.amber,
      //         ),
      //         IconButton(
      //           onPressed: () {},
      //           icon: Icon(Icons.star_outlined),
      //           iconSize: 20,
      //           color: Colors.amber,
      //         ),
      //         IconButton(
      //           onPressed: () {},
      //           icon: Icon(Icons.star_half_outlined),
      //           iconSize: 20,
      //           color: Colors.amber,

      //         ),
      //         IconButton(
      //           onPressed: () {},
      //           icon: Icon(Icons.star_border),
      //           iconSize: 20,
      //           color: Colors.amber,
      //         ),

      //       ],
      //     ),
      SizedBox(height: 14),
      Align(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ElevatedButton(onPressed: () {}, child: Text('Buy Now')),
        ),
      ),

      SizedBox(height: 14),
      SizedBox(
        width: double.infinity,
        child: Align(
          child: Align(
            alignment: Alignment.center,
            child: OutlinedButton(onPressed: () {}, child: Text('Favorite')),
          ),
        ),
      ),
    ];
    var children = list;
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: children,
      ),
    );
  }
}

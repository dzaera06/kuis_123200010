import 'package:flutter/material.dart'; 
import 'package:kuispraktpm/pages/login.dart';
import 'package:kuispraktpm/pages/detail.dart';
import 'package:kuispraktpm/pages/produklist.dart';
import 'package:kuispraktpm/main.dart';

class ProdukListPage extends StatelessWidget{
  final List<Map<String, String>> products = [ 
    { 
      'name': 'Tas', 
      'brand': 'Eiger', 
      'sold': '100', 
      'price': '10000', 
      'image': 'assets/', 
    }, 
    { 
      'name': 'Sepatu', 
      'brand': 'Nike', 
      'sold': '200', 
      'price': '20000', 
      'image': 'assets/', 
    }, 
  ]; 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 

}
    appBar: AppBar(title = const Text('List Produk')), 
      body: GridView.builder( 
        gridDelegate = const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2), 
        itemCount = products.length, 
        itemBuilder = (context, index) { 
          return GestureDetector( 
            onTap: () { 
              Navigator.push( 
                context, 
                MaterialPageRoute( 
                  builder: (context) => ProductDetailPage(product: products[index]), 
                ), 
              ); 
            }, 
            child: Card( 
              child: Column( 
                children: [ 
                  Image.asset(products[index]['image']!), 
                  Text(products[index]['name']!), 
                  Text('Brand: ${products[index]['brand']}'), 
                  Text('Terjual: ${products[index]['sold']}'), 
                  Text('Harga: ${products[index]['price']}'), 
                ], 
              ), 
            ), 
          ); 
        }, {superkey}, 
      ), 
    ); 
  } 
}
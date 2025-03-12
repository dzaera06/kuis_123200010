// ignore_for_file: unused_import

import 'package:flutter/material.dart'; 
import 'package:kuispraktpm/pages/login.dart';
import 'package:kuispraktpm/pages/detail.dart';
import 'package:kuispraktpm/pages/produklist.dart';
import 'package:kuispraktpm/main.dart';

class DetailPage extends StatelessWidget { 
  final Map<String, String> product; 
 
  const DetailPage({superkey, required this.product}); 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar(title: Text(product['name']!)), 
      body: Padding( 
        padding: const EdgeInsets.all(16.0), 
        child: Column( 
          children: [ 
            Image.asset(product['image']!), 
            Text('Nama: ${product['name']}'), 
            Text('Brand: ${product['brand']}'), 
            Text('Terjual: ${product['sold']}'), 
            Text('Harga: ${product['price']}'), 
            ElevatedButton( 
              onPressed: () { 
                // Logika untuk menambahkan ke keranjang 
              }, 
              child: const Text('Tambahkan ke Keranjang'), 
            ), 
            ElevatedButton( 
              onPressed: () { 
                Navigator.pop(context); 
              }, 
              child: const Text('Kembali ke List Produk'), 
            ), 
          ], 
        ), 
      ), 
    ); 
  } 
}
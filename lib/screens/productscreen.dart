import 'package:flutter/material.dart';
import 'package:tugas7/models/product.dart';
import 'package:tugas7/models/cart.dart';
import 'package:provider/provider.dart';
import 'cartscreen.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final produkList = [
      Product("Moisturizer"),
      Product("Serum"),
      Product("Parfume"),
      Product("Sun Screen"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
        backgroundColor: Colors.pinkAccent,
        actions: [
          // ...existing code...
          Consumer<Cart>(
            builder: (context, cart, _) {
              final count = cart.items.length;
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Cartscreen()),
                      );
                    },
                  ),
                  if (count > 0)
                    Positioned(
                      right: 6,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          count.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          // ...existing code...
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: produkList.length,
        itemBuilder: (context, index) {
          final product = produkList[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(
                product.nama,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  context.read<Cart>().add(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${product.nama} Di Tambahkan Ke Keranjang"),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text("Tambah"),
              ),
            ),
          );
        },
      ),
    );
  }
}
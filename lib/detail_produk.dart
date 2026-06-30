import 'package:flutter/material.dart';

class DetailProduk extends StatelessWidget {
  final Map mapData;
  const DetailProduk({super.key, required this.mapData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        backgroundColor: const Color.fromARGB(255, 250, 237, 202),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Card(
          elevation: 12,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  title: const Text('ID Produk'),
                  subtitle: Text(mapData['id_produk']),
                ),
                ListTile(
                  title: const Text('Nama Produk'),
                  subtitle: Text(mapData['nama_produk']),
                ),
                ListTile(
                  title: const Text('Harga Produk'),
                  subtitle: Text(mapData['harga_produk']),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
import 'dart:convert';
import 'package:app_produk/halaman_produk.dart';
import 'package:app_produk/main.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class UbahProduk extends StatefulWidget {
  final Map mapData;
  const UbahProduk({super.key, required this.mapData});

  @override
  State<UbahProduk> createState() => _UbahProdukState();
}

class _UbahProdukState extends State<UbahProduk> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController idProduk;
  late TextEditingController namaProduk;
  late TextEditingController hargaProduk;
  final logger = Logger();

  @override
  void initState() {
    idProduk = TextEditingController(text: widget.mapData['id_produk']);
    namaProduk = TextEditingController(text: widget.mapData['nama_produk']);
    hargaProduk = TextEditingController(text: widget.mapData['harga_produk']);
    super.initState();
  }

  Future<bool> ubah() async {
    try {
      final respon = await http.post(
          Uri.parse('http://192.168.1.35/api_produk/edit.php'),
          body: {
            "id_produk": idProduk.text,
            "nama_produk": namaProduk.text,
            "harga_produk": hargaProduk.text,
          });
      if (respon.statusCode == 200) {
        final data = jsonDecode(respon.body);
        if (data['success'] == true) {
          return true;
        }
      }
      return false;
    } catch (e) {
      logger.e("Terjadi kesalahan: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ubah Produk'),
        backgroundColor: const Color.fromARGB(255, 250, 237, 202),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: namaProduk,
                decoration: InputDecoration(
                    hintText: "Nama Produk",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nama produk tidak boleh kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: hargaProduk,
                decoration: InputDecoration(
                    hintText: "Harga Produk",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12))),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Harga produk tidak boleh kosong";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 250, 237, 202),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final result = await ubah();
                    if (mounted) {
                      if (result) {
                        final snackBar =
                            const SnackBar(content: Text('Data berhasil diubah'));
                        scaffoleMessageKey.currentState!.showSnackBar(snackBar);
                      } else {
                        final snackBar =
                            const SnackBar(content: Text('Data gagal diubah'));
                        scaffoleMessageKey.currentState!.showSnackBar(snackBar);
                      }
                      navigatorKey.currentState!.pushAndRemoveUntil(
                          MaterialPageRoute(
                              builder: (context) => const HalamanProduk()),
                          (route) => false);
                    }
                  }
                },
                child: const Text('Ubah'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
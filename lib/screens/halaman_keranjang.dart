// lib/screens/halaman_keranjang.dart
import 'package:flutter/material.dart';
import 'package:t7_santy/models/product.dart'; // Pastikan sesuai nama folder proyek baru
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          Consumer<Keranjang>(
            builder: (context, keranjang, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Text(
                  "${keranjang.jumlah} item",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          if (value.items.isEmpty) {
            return Center(
              child: Text("Keranjang kosong", style: TextStyle(fontSize: 18)),
            );
          }
          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              var data = value.items[index];
              return ListTile(
                title: Text(data.nama!),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    value.remove(data);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

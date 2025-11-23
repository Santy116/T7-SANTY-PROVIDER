// lib/main.dart
import 'package:flutter/material.dart';
import 'package:t7_santy/models/product.dart';
import 'package:t7_santy/screens/halaman_keranjang.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Keranjang(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplikasi Belanja",
      home: HalamanBelanja(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanBelanja extends StatelessWidget {
  const HalamanBelanja({super.key});

  @override
  Widget build(BuildContext context) {
    List<Product> product = [
      Product("Monitor"),
      Product("CPU"),
      Product("Printer"),
      Product("Mouse"),
      Product("Keyboard"),
      Product("Speaker"),
      Product("Webcam"),
      Product("Headset"),
      Product("Flashdisk"),
      Product("SSD"),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Belanja"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          Consumer<Keranjang>(
            builder: (context, keranjang, child) {
              return IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HalamanKeranjang()),
                  );
                },
                icon: Stack(
                  children: [
                    Icon(Icons.shopify),
                    if (keranjang.jumlah > 0)
                      Positioned(
                        top: 3,
                        right: 3,
                        child: CircleAvatar(
                          radius: 9,
                          backgroundColor: Colors.red,
                          child: Text(
                            '${keranjang.jumlah}',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: product.length,
        itemBuilder: (context, index) {
          var data = product[index];
          return Card(
            child: ListTile(
              title: Text(data.nama ?? "Data tidak ada"),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false).add(data);
                },
                icon: Icon(Icons.shopping_cart_checkout),
              ),
            ),
          );
        },
      ),
    );
  }
}

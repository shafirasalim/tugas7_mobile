import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/product.dart';
import 'screens/halaman_keranjang.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Keranjang(),
      child: const MyApp(),
    ),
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
    List<Product> products = [Product("Monitor"), Product("PSU"), Product("Keyboard")];
    return Scaffold(
      appBar: AppBar(
        title: Text("Belanja"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HalamanKeranjang()),
              );
            },
            icon: Stack(
              children: [
                Icon(Icons.shopify, size: 28),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Consumer<Keranjang>(
                    builder: (context, keranjang, child) {
                      return CircleAvatar(
                        radius: 9,
                        backgroundColor: Colors.red,
                        child: Text(
                          keranjang.items.length.toString(),
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          )
        ],

      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var data = products[index];
          return Card(
            child: ListTile(
              title: Text(data.nama!),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false).add(data);
                },
                icon: Icon(Icons.shopping_cart_checkout),
              ),
            ),
          ); // ← DIBENARKAN, tadinya tidak ada ";"
        },
      ),
    );
  }
}

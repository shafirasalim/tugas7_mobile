import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas7/models/product.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          if (value.items.isEmpty) {
            return Center(child: Text("Data Kosong"));
          }
          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              var data = value.items[index];

              return ListTile(
                title: Text(data.nama!),
                trailing: ElevatedButton(
                  onPressed: () {
                    Provider.of<Keranjang>(context, listen: false).remove(data);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("Hapus"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

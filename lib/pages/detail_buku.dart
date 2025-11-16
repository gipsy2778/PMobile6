import 'package:flutter/material.dart';
import '../models/buku.dart';

class DetailBuku extends StatelessWidget {
  final Buku buku;

  const DetailBuku({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(buku.judul)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(buku.gambar),
            const SizedBox(height: 16),
            Text(
              buku.judul,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Penulis: ${buku.penulis}"),
            const SizedBox(height: 16),
            Text(buku.deskripsi),
          ],
        ),
      ),
    );
  }
}

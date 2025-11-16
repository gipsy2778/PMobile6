import 'package:flutter/material.dart';
import '../models/buku.dart';
import '../pages/detail_buku.dart';

class BookItemList extends StatelessWidget {
  final Buku buku;

  const BookItemList({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailBuku(buku: buku)),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 70,
                height: 100,
                child: Image.asset(buku.gambar, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(buku.judul,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(buku.penulis),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

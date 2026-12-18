import 'package:flutter/material.dart';

class HalamanCatatan extends StatelessWidget {
  const HalamanCatatan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan')),
      body: const Center(
        child: Text(
          'Daftar catatan kuliah',
          style: TextStyle(fontSize: 18),
        ),
      ),
      // Tombol melayang yang menempel pada cekungan bilah
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tambah catatan baru')),
          );
        },
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // BottomAppBar berisi aksi, bukan tujuan navigasi
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.search),
              tooltip: 'Cari',
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.filter_list),
              tooltip: 'Filter',
              onPressed: () {},
            ),
            const SizedBox(width: 40), // Ruang untuk FloatingActionButton
            IconButton(
              icon: const Icon(Icons.sort),
              tooltip: 'Urutkan',
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              tooltip: 'Lainnya',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

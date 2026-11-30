import 'package:flutter/material.dart';

import '../models/alat_camping.dart';
import '../models/user_session.dart';
import '../widgets/alat_card.dart';
import 'detail_produk_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _kategoriDipilih = 'Semua';
  String _kataKunci = '';

  final List<String> _daftarKategori = [
    'Semua',
    'Alat Masak',
    'Tenda',
    'Tas',
    'Alas Kaki',
  ];

  @override
  Widget build(BuildContext context) {
    final List<AlatCamping> alatTersaring = daftarAlatCamping.where((alat) {
      final cocokKategori =
          _kategoriDipilih == 'Semua' || alat.kategori == _kategoriDipilih;
      final cocokPencarian = alat.nama.toLowerCase().contains(
        _kataKunci.toLowerCase(),
      );
      return cocokKategori && cocokPencarian;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Sapaan & Avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hai, ${UserSession.namaLengkap}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                      const Text(
                        'Ingin sewa apa\nhari ini?',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          color: Color(0xFF1E2611),
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: const Color(0xFF7B904B),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/avatar.png',
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Search Bar
              TextField(
                onChanged: (val) => setState(() => _kataKunci = val),
                decoration: InputDecoration(
                  hintText: 'Cari tenda, kompor, carrier...',
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFFF1F3EE),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Filter Kategori Horizontal (ListView)
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _daftarKategori.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final kategori = _daftarKategori[index];
                    final aktif = kategori == _kategoriDipilih;
                    return ChoiceChip(
                      label: Text(kategori),
                      selected: aktif,
                      selectedColor: const Color(0xFF7B904B),
                      backgroundColor: const Color(0xFFF1F3EE),
                      labelStyle: TextStyle(
                        color: aktif ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                      onSelected: (_) =>
                          setState(() => _kategoriDipilih = kategori),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),

              // Banner Promo sesuai desain
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7B904B), Color(0xFFA6B97C)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Promo Spesial Akhir Pekan',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'DISKON 20% Paket Camping',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Khusus wilayah Kabupaten Garut',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              const Text(
                'Katalog Alat Camping',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2611),
                ),
              ),
              const SizedBox(height: 10),

              // GridView Katalog (Poin 1e)
              Expanded(
                child: GridView.builder(
                  itemCount: alatTersaring.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  itemBuilder: (context, index) {
                    final alat = alatTersaring[index];
                    return AlatCard(
                      alat: alat,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailProdukScreen(alat: alat),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

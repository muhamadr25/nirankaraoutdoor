class AlatCamping {
  final String id;
  final String nama;
  final String kategori;
  final int hargaPerHari;
  final double rating;
  final String deskripsi;
  final String gambar;

  AlatCamping({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.hargaPerHari,
    required this.rating,
    required this.deskripsi,
    required this.gambar,
  });
}

final List<AlatCamping> daftarAlatCamping = [
  AlatCamping(
    id: '1',
    nama: 'Cooking Set',
    kategori: 'Alat Masak',
    hargaPerHari: 7000,
    rating: 4.9,
    deskripsi:
        'Nesting cooking set sangat ideal untuk petualangan di alam bebas karena praktis, mudah dibawa, dan multifungsi.',
    gambar: 'assets/images/cooking_set.png',
  ),
  AlatCamping(
    id: '2',
    nama: 'Kompor Kotak',
    kategori: 'Alat Masak',
    hargaPerHari: 10000,
    rating: 4.8,
    deskripsi:
        'Kompor portable lipat dengan pelindung angin sehingga api tetap stabil saat memasak di area camping.',
    gambar: 'assets/images/kompor.png',
  ),
  AlatCamping(
    id: '3',
    nama: 'Carrier',
    kategori: 'Tas',
    hargaPerHari: 25000,
    rating: 4.9,
    deskripsi:
        'Tas gunung ergonomis dengan backsystem nyaman, rangka kokoh, dan dilengkapi rain cover bawaan.',
    gambar: 'assets/images/carrier.png',
  ),
  AlatCamping(
    id: '4',
    nama: 'Sepatu Gunung',
    kategori: 'Alas Kaki',
    hargaPerHari: 30000,
    rating: 4.7,
    deskripsi:
        'Sepatu tracking waterproof dengan sol anti-slip untuk medan berbatu dan berlumpur.',
    gambar: 'assets/images/sepatu.png',
  ),
  AlatCamping(
    id: '5',
    nama: 'Tenda Dome 4P',
    kategori: 'Tenda',
    hargaPerHari: 35000,
    rating: 4.9,
    deskripsi:
        'Tenda kapasitas 4 orang double layer tahan hujan dan angin, mudah dipasang oleh pemula.',
    gambar: 'assets/images/tenda.png',
  ),
  AlatCamping(
    id: '6',
    nama: 'Gas Portable',
    kategori: 'Alat Masak',
    hargaPerHari: 12000,
    rating: 4.8,
    deskripsi:
        'Tabung gas kaleng praktis untuk kompor portable camping, aman dan siap pakai.',
    gambar: 'assets/images/gas.png',
  ),
];
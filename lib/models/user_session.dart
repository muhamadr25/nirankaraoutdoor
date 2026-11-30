class UserSession {
  // Akun default agar bisa langsung login untuk demo/pengujian
  static String namaLengkap = 'Roprop';
  static String noHp = '085800800123';
  static String email = 'roprop@gmail.com';
  static String password = 'Admin123';

  static void simpanAkunBaru({
    required String nama,
    required String hp,
    required String emailBaru,
    required String passwordBaru,
  }) {
    namaLengkap = nama;
    noHp = hp;
    email = emailBaru;
    password = passwordBaru;
  }
}
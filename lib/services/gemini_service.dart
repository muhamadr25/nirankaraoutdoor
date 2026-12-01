import 'dart:async';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';

  // Menggunakan model resmi yang dikenali oleh API Key kamu
  final List<String> _daftarModel = [
    'gemini-3.5-flash-lite',
    'gemini-3.6-flash',
    'gemini-3.1-flash-lite',
    'gemini-3.8-flash',
  ];

  GenerativeModel _buatModel(String namaModel) {
    return GenerativeModel(
      model: namaModel,
      apiKey: _apiKey,
      systemInstruction: Content.system(
        'Kamu adalah Asisten Virtual resmi dari Nirankara Outdoor, tempat sewa peralatan outdoor & camping terlengkap di Kabupaten Garut. '
        'Tugasmu membantu pelanggan merekomendasikan alat camping yang perlu disewa (seperti tenda, cooking set, kompor kotak, carrier, sepatu gunung, dan gas portable) berdasarkan jumlah orang, durasi, dan lokasi camping mereka. '
        'Jawab dengan bahasa Indonesia yang ramah, ringkas, terstruktur, dan fokus pada perlengkapan camping.',
      ),
    );
  }

  Future<String> kirimPesan(String pesanUser) async {
    String errorTerakhir = '';

    for (final namaModel in _daftarModel) {
      // Coba maksimal 2 kali per model jika terkena antrean server (503)
      for (int percobaan = 1; percobaan <= 2; percobaan++) {
        try {
          final model = _buatModel(namaModel);
          final response = await model
              .generateContent([Content.text(pesanUser)])
              .timeout(const Duration(seconds: 15));

          if (response.text != null && response.text!.isNotEmpty) {
            return response.text!;
          }
        } on TimeoutException {
          errorTerakhir = 'Waktu tunggu server habis.';
          break; // Pindah ke model berikutnya
        } catch (e) {
          errorTerakhir = e.toString();

          if (errorTerakhir.contains('quota') ||
              errorTerakhir.contains('429')) {
            return 'Kuota harian gratis API Gemini telah tercapai. Silakan coba kembali setelah kuota di-reset atau perbarui API Key.';
          }

          if (errorTerakhir.contains('503') ||
              errorTerakhir.contains('UNAVAILABLE')) {
            if (percobaan < 2) {
              await Future.delayed(const Duration(seconds: 2));
              continue;
            }
            break;
          }

          return 'Gagal terhubung ke Asisten AI.\nDetail: $errorTerakhir';
        }
      }
    }

    return 'Server Asisten AI sedang padat sementara. Silakan tekan kirim ulang dalam beberapa detik.';
  }
}

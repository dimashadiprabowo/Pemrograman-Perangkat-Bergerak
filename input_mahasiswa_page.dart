import 'package:flutter/material.dart';
import 'models/mahasiswa.dart'; // Impor model yang sudah dibuat

class InputMahasiswaPage extends StatefulWidget {
  const InputMahasiswaPage({super.key});

  @override
  State<InputMahasiswaPage> createState() => _InputMahasiswaPageState();
}

class _InputMahasiswaPageState extends State<InputMahasiswaPage> {
  // Controller untuk setiap TextField agar kita bisa mengambil nilainya
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();
  final _alamatController = TextEditingController();
  final _kontakController = TextEditingController();

  // Penting! Selalu dispose controller saat widget tidak lagi digunakan
  // untuk mencegah kebocoran memori (memory leaks).
  @override
  void dispose() {
    _namaController.dispose();
    _umurController.dispose();
    _alamatController.dispose();
    _kontakController.dispose();
    super.dispose();
  }

  void _simpanData() {
    // Ambil teks dari setiap controller
    final nama = _namaController.text;
    final umur = _umurController.text;
    final alamat = _alamatController.text;
    final kontak = _kontakController.text;

    // Validasi: periksa apakah ada field yang kosong
    if (nama.isEmpty || umur.isEmpty || alamat.isEmpty || kontak.isEmpty) {
      // Tampilkan pesan error jika validasi gagal
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Semua field harus diisi!'),
        ),
      );
      return; // Hentikan eksekusi fungsi
    }

    // Buat objek Mahasiswa dari data yang diinput
    final mahasiswaBaru = Mahasiswa(
      nama: nama,
      umur: umur,
      alamat: alamat,
      kontak: kontak,
    );

    // Return data ke halaman sebelumnya menggunakan Navigator.pop
    // Objek 'mahasiswaBaru' adalah data yang kita kirim kembali.
    Navigator.pop(context, mahasiswaBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Data Mahasiswa'),
      ),
      body: SingleChildScrollView( // Agar bisa di-scroll jika keyboard muncul
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _umurController,
              decoration: const InputDecoration(labelText: 'Umur'),
              keyboardType: TextInputType.number, // Keyboard khusus angka
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _alamatController,
              decoration: const InputDecoration(labelText: 'Alamat'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _kontakController,
              decoration: const InputDecoration(labelText: 'Kontak'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _simpanData, // Panggil fungsi _simpanData saat ditekan
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
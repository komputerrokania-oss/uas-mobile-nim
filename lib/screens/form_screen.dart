
import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/destinasi.dart';

class FormScreen extends StatefulWidget {
  final Destinasi? destinasi;

  const FormScreen({
    super.key,
    this.destinasi,
  });

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final DBHelper dbHelper = DBHelper();

  final namaController = TextEditingController();
  final lokasiController = TextEditingController();
  final deskripsiController = TextEditingController();
  final hargaController = TextEditingController();
  final gambarController = TextEditingController();

  bool get isEdit => widget.destinasi != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      namaController.text = widget.destinasi!.nama;
      lokasiController.text = widget.destinasi!.lokasi;
      deskripsiController.text = widget.destinasi!.deskripsi;
      hargaController.text =
          widget.destinasi!.hargaTiket.toString();
      gambarController.text = widget.destinasi!.gambar;
    }
  }

  Future<void> simpanData() async {
    if (namaController.text.trim().isEmpty ||
        lokasiController.text.trim().isEmpty ||
        deskripsiController.text.trim().isEmpty ||
        hargaController.text.trim().isEmpty ||
        gambarController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom wajib diisi!'),
        ),
      );
      return;
    }

    final harga = int.tryParse(hargaController.text.trim());

    if (harga == null || harga < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harga tiket harus berupa angka positif!'),
        ),
      );
      return;
    }

    final wisata = Destinasi(
      id: widget.destinasi?.id,
      nama: namaController.text.trim(),
      lokasi: lokasiController.text.trim(),
      deskripsi: deskripsiController.text.trim(),
      hargaTiket: harga,
      gambar: gambarController.text.trim(),
    );

    if (isEdit) {
      await dbHelper.updateDestinasi(wisata);
    } else {
      await dbHelper.tambahDestinasi(wisata);
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEdit
              ? 'Destinasi berhasil diperbarui!'
              : 'Destinasi berhasil ditambahkan!',
        ),
      ),
    );

    Navigator.pop(context, true);
  }

  Widget inputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    lokasiController.dispose();
    deskripsiController.dispose();
    hargaController.dispose();
    gambarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),
      appBar: AppBar(
        title: Text(
          isEdit ? 'Edit Destinasi' : 'Tambah Destinasi',
        ),
        backgroundColor: const Color(0xFF3985D6),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.add_location_alt,
              size: 65,
              color: Color(0xFF3985D6),
            ),

            const SizedBox(height: 20),

            inputField(
              label: 'Nama Destinasi',
              controller: namaController,
              icon: Icons.place,
            ),

            inputField(
              label: 'Lokasi',
              controller: lokasiController,
              icon: Icons.location_on,
            ),

            inputField(
              label: 'Deskripsi',
              controller: deskripsiController,
              icon: Icons.description,
              maxLines: 4,
            ),

            inputField(
              label: 'Harga Tiket (Rp)',
              controller: hargaController,
              icon: Icons.payments,
              keyboardType: TextInputType.number,
            ),

            inputField(
              label: 'URL Gambar',
              controller: gambarController,
              icon: Icons.image,
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: simpanData,
                icon: const Icon(Icons.save),
                label: Text(
                  isEdit ? 'Simpan Perubahan' : 'Simpan Destinasi',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3985D6),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class Destinasi {
  final int? id;
  final String nama;
  final String lokasi;
  final String deskripsi;
  final int hargaTiket;
  final String gambar;

  Destinasi({
    this.id,
    required this.nama,
    required this.lokasi,
    required this.deskripsi,
    required this.hargaTiket,
    required this.gambar,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'lokasi': lokasi,
      'deskripsi': deskripsi,
      'harga_tiket': hargaTiket,
      'gambar': gambar,
    };
  }

  factory Destinasi.fromMap(Map<String, dynamic> map) {
    return Destinasi(
      id: map['id'],
      nama: map['nama'],
      lokasi: map['lokasi'],
      deskripsi: map['deskripsi'],
      hargaTiket: map['harga_tiket'],
      gambar: map['gambar'],
    );
  }
}

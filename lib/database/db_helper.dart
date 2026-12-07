
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/destinasi.dart';

class DBHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String pathDB = join(
      await getDatabasesPath(),
      'wisataku.db',
    );

    return await openDatabase(
      pathDB,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE destinasi (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT NOT NULL,
            lokasi TEXT NOT NULL,
            deskripsi TEXT NOT NULL,
            harga_tiket INTEGER NOT NULL,
            gambar TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // MENAMBAHKAN DATA
  Future<int> tambahDestinasi(Destinasi destinasi) async {
    final db = await database;
    return await db.insert(
      'destinasi',
      destinasi.toMap()..remove('id'),
    );
  }

  // MENAMPILKAN SEMUA DATA
  Future<List<Destinasi>> getDestinasi() async {
    final db = await database;

    final List<Map<String, dynamic>> hasil =
        await db.query('destinasi', orderBy: 'id DESC');

    return hasil.map((e) => Destinasi.fromMap(e)).toList();
  }

  // MENGUBAH DATA
  Future<int> updateDestinasi(Destinasi destinasi) async {
    final db = await database;

    return await db.update(
      'destinasi',
      destinasi.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [destinasi.id],
    );
  }

  // MENGHAPUS DATA
  Future<int> hapusDestinasi(int id) async {
    final db = await database;

    return await db.delete(
      'destinasi',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

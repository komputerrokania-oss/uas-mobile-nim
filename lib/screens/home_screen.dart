
import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/destinasi.dart';
import 'detail_screen.dart';
import 'form_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DBHelper dbHelper = DBHelper();

  List<Destinasi> daftarWisata = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    muatData();
  }

  Future<void> muatData() async {
    final data = await dbHelper.getDestinasi();

    if (!mounted) return;

    setState(() {
      daftarWisata = data;
      loading = false;
    });
  }

  Future<void> tambahData() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FormScreen(),
      ),
    );

    if (hasil == true) {
      muatData();
    }
  }

  Future<void> bukaDetail(Destinasi wisata) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(destinasi: wisata),
      ),
    );

    if (hasil == true) {
      muatData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F8FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF3985D6),
        foregroundColor: Colors.white,
        title: const Text(
          'WisataKu',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: RefreshIndicator(
        onRefresh: muatData,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'Jelajahi Indonesia!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2876C7),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Temukan destinasi wisata favoritmu.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 22),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFDCEEFF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.explore,
                    size: 45,
                    color: Color(0xFF3985D6),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Nikmati keindahan alam dan budaya Indonesia.',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Destinasi Wisata',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${daftarWisata.length} Destinasi'),
              ],
            ),

            const SizedBox(height: 12),

            if (loading)
              const Center(child: CircularProgressIndicator())
            else if (daftarWisata.isEmpty)
              const Padding(
                padding: EdgeInsets.all(35),
                child: Column(
                  children: [
                    Icon(
                      Icons.travel_explore,
                      size: 65,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada destinasi wisata.',
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text('Tekan tombol + untuk menambahkan data.'),
                  ],
                ),
              )
            else
              ...daftarWisata.map((wisata) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        wisata.gambar,
                        width: 75,
                        height: 75,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 75,
                            height: 75,
                            color: Colors.blue.shade100,
                            child: const Icon(Icons.landscape),
                          );
                        },
                      ),
                    ),
                    title: Text(
                      wisata.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(wisata.lokasi),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                    ),
                    onTap: () => bukaDetail(wisata),
                  ),
                );
              }),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3985D6),
        foregroundColor: Colors.white,
        onPressed: tambahData,
        child: const Icon(Icons.add),
      ),
    );
  }
}

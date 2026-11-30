import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
  ));
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    pindahHalaman();
  }

  void pindahHalaman() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home, size: 90, color: Colors.lightBlue),
            SizedBox(height: 16),
            Text(
              'SmartCity',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlue,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Kota Cerdas, Masyarakat Peduli',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 28),
            CircularProgressIndicator(color: Colors.lightBlue),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final jenisController = TextEditingController();
  final lokasiController = TextEditingController();
  final keteranganController = TextEditingController();
  final nomorcontroller = TextEditingController();
  final Judulcontroller = TextEditingController();

  @override
  void dispose() {
    jenisController.dispose();
    lokasiController.dispose();
    keteranganController.dispose();
    nomorcontroller.dispose();
    super.dispose();
  }

  void kirimLaporan() {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Laporan berhasil dikirim'),
        backgroundColor: Colors.lightBlue,
        duration: Duration(seconds: 3),
      ),
    );
  }

  void resetForm() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(Icons.delete_outline, size: 50), 
          iconColor: Colors.red ,
          title: const Text('Konfirmasi Hapus'),
          content: const Text('Apakah Anda yakin ingin Menghapus Laporan?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('BATAL'),
            ),
            ElevatedButton(
              onPressed: () {
                jenisController.clear();
                lokasiController.clear();
                keteranganController.clear();
                nomorcontroller.clear();
                Navigator.pop(context); 
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('HAPUS'),
            ),
          ],
        );
      },
    );
  }

  Widget halamanLaporan() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.lightBlue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.lightBlue.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.assignment, size: 44, color: Colors.lightBlue),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Form Laporan Masyarakat',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Lengkapi data laporan fasilitas umum.',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text('Nama Pelapor',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextField(
              controller: jenisController,
              decoration: const InputDecoration(
                hintText: 'Contoh: Andi Pratama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Text('No Telepon',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextField(
              controller: nomorcontroller,
              decoration: const InputDecoration(
                hintText: 'Contoh: 081234567890',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Text('Judul Laporan',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextField(
              controller: Judulcontroller,
              decoration: const InputDecoration(
                hintText: 'Contoh: Jalan berlubang',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Text('Lokasi Kejadian',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextField(
              controller: lokasiController,
              decoration: const InputDecoration(
                hintText: 'Contoh: Jalan Cikutra, Bandung',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Text('Deksripsi Laporan',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextField(
              controller: keteranganController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Contoh: Terdapat lubang besar yang membahayakan pengendara.',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget halamanProfile() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          const CircleAvatar(
          radius: 40,
          backgroundColor: Colors.lightBlue,
          child: Icon(Icons.person, size: 45, color: Colors.white),
          
        ),  
            Text(
              'Profile ',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            const Center(child: Text('Andika Rahma Raihan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            const Center(child: Text('NIM: 707012530001 | 49-03')),
            const Center(child: Text('Program Studi: D4 SIKC')),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Soal 2: AppBar
      appBar: AppBar(
        title: const Text('SmartCity'),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
      ),

      body: currentIndex == 0 ? halamanLaporan() : halamanProfile(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (currentIndex == 0)
            BottomAppBar(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: kirimLaporan,
                      icon: const Icon(Icons.send, size: 18),
                      label: const Text('Simpan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: resetForm,
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: const Text('Hapus'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          BottomNavigationBar(
            currentIndex: currentIndex,
            selectedItemColor: Colors.blue,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            items: const [
              
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment),
                label: 'Laporan',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profil',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Beranda',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
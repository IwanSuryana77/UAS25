import 'package:flutter/material.dart';

class SlipGajiFormPage extends StatelessWidget {
  final String nama;
  final String bulan;
  final int gajiPokok;
  final int tunjangan;
  final int potongan;

  const SlipGajiFormPage({
    super.key,
    this.nama = "Iwan Setiawan",
    this.bulan = "Desember 2025",
    this.gajiPokok = 5000000,
    this.tunjangan = 1000000,
    this.potongan = 500000,
  });

  @override
  Widget build(BuildContext context) {
    final totalGaji = gajiPokok + tunjangan - potongan;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Slip Gaji"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Slip Gaji Karyawan",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(),
                Text("👤 Nama: $nama"),
                Text("📅 Bulan: $bulan"),
                const SizedBox(height: 12),
                Text("💼 Gaji Pokok: Rp $gajiPokok"),
                Text("🎁 Tunjangan: Rp $tunjangan"),
                Text("❌ Potongan: Rp $potongan"),
                const SizedBox(height: 12),
                const Divider(),
                Text(
                  "💰 Total Gaji Diterima: Rp $totalGaji",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class SlipGajiFormPage extends StatelessWidget {
//   final String nama;
//   final String bulan;
//   final String gaji;

//   const  SlipGajiFormPage ({
//     super.key,
//     required this.nama,
//     required this.bulan,
//     required this.gaji,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Slip Gaji Karyawan")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           elevation: 6,
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text("Slip Gaji",
//                     style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blueAccent)),
//                 const Divider(),
//                 Text("Nama: $nama"),
//                 Text("Bulan: $bulan"),
//                 Text("Total Gaji: Rp $gaji"),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

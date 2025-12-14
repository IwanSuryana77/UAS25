import 'package:flutter/material.dart';
import '../pages/absen_masuk_pages.dart';
import '../pages/absen_pulang_pages.dart';

// Asumsi AppColors.primary didefinisikan, jika tidak, ganti dengan Color(0xFF2D82F4)
class AppColors {
  static const primary = Color(0xFF2D82F4);
}

class AbsenCard extends StatefulWidget {
  const AbsenCard({super.key, Color? backgroundColor});

  @override
  State<AbsenCard> createState() => _AbsenCardState();
}

class _AbsenCardState extends State<AbsenCard> {
  late String currentTime;

  // Variabel untuk menampung status absensi (Contoh data dari gambar)
  // String jamMasuk = "05:14";
  bool sudahAbsenMasuk = true;
  String jamPulang = "Belum Absen";
  String jamMasuk = "Belum Absen";
  // String? get jamMasuk => null;

  // bool sudahAbsenPulang = false;

  @override
  void initState() {
    super.initState();
    currentTime = _getTime();

    // Timer untuk update waktu secara realtime
    Stream.periodic(const Duration(seconds: 1)).listen((_) {
      if (mounted) {
        setState(() => currentTime = _getTime());
      }
    });
  }

  String _getTime() {
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2, '0')}:"
        "${now.minute.toString().padLeft(2, '0')}:"
        "${now.second.toString().padLeft(2, '0')}";
  }

  String _bulan(int bulan) {
    const listBulan = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "Mei",
      "Jun",
      "Jul",
      "Agu",
      "Sep",
      "Okt",
      "Nov",
      "Des",
    ];
    return listBulan[bulan - 1];
  }

  // Widget pembantu untuk menampilkan status Jam Masuk/Pulang
  Widget _absenStatusItem({
    required String title,
    required String time,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    String? imageUrl,
  }) {
    // Tentukan apakah statusnya 'Belum Absen'
    final isPending = time == "Belum Absen";

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          decoration: BoxDecoration(
            color: isPending ? Colors.white : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Ikon atau Avatar
                  if (imageUrl != null && imageUrl.isNotEmpty)
                    const CircleAvatar(
                      radius: 18,
                      // Placeholder, Ganti dengan NetworkImage atau AssetImage
                      backgroundImage: AssetImage(
                        'assets/images/header.jpg',
                      ),
                    )
                  else
                    Icon(icon, size: 22, color: iconColor),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Padding(
                // Penyesuaian padding agar waktu sejajar dengan Judul jika icon ada
                padding: const EdgeInsets.only(left: 38),
                child: Text(
                  time,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isPending ? FontWeight.w500 : FontWeight.bold,
                    color: isPending ? Colors.red.shade600 : Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final tgl = "${now.day} ${_bulan(now.month)} ${now.year}";

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                color: AppColors.primary,
                size: 26,
              ),
              const SizedBox(width: 8),
              const Text(
                "Tanggal",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            tgl,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 12),

          // Jam Realtime
          Text(
            currentTime,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Absensi Jam 08:00 - 17:00",
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          
          Row(
            children: [
              _absenStatusItem(
                title: "Jam Masuk",
                time: jamMasuk,
                icon: Icons.camera_alt,
                iconColor: AppColors.primary,
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AbsenMasukPage()),
                  );

                  if (result != null && mounted) {
                    setState(() {
                      jamMasuk = result;
                    });
                  }
                },
              ),

              const SizedBox(width: 12),

              Container(width: 1, height: 50, color: Colors.grey.shade300),

              const SizedBox(width: 12),

              _absenStatusItem(
                title: "Jam Pulang",
                time: jamPulang,
                icon: Icons.camera_alt,
                iconColor: Colors.green.shade700,
                onTap: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AbsenPulangPage()),
                  );

                  if (result != null && mounted) {
                    setState(() {
                      jamPulang = result;
                });
              }
             },
            ),
           ],
          ),     
        ],
      ),
    );
  }
}

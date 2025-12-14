import 'package:flutter/material.dart';
import 'package:absenin_app/pages_menu.dart/lembur.dart'; 
import 'package:absenin_app/pages_menu.dart/slip_gaji.dart'; // pastikan file ini ada

class MenuGrid extends StatelessWidget {
  const MenuGrid({super.key});

  // Fungsi untuk menentukan halaman tujuan
  Widget _getPage(String label) {
    switch (label) {
      case "Lembur":
        return const LemburPage(); // panggil langsung halaman lembur
      case "Slip Gaji":
        return const SlipGajiFormPage(); // panggil halaman slip gaji
      default:
        return Scaffold(
          appBar: AppBar(title: Text(label)),
          body: Center(child: Text("Halaman $label belum dibuat")),
        );
    }
  }

  // Widget Item Menu
  Widget _menuItem(
    BuildContext context,
    String label,
    IconData icon,
    int? count,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => _getPage(label)),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.05),
                      blurRadius: 5,
                      spreadRadius: 1,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(child: Icon(icon, size: 38, color: color)),
              ),
              if (count != null)
                Positioned(
                  right: -5,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: count > 0
                          ? Colors.green.shade600
                          : Colors.grey.shade400,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 20,
                      minHeight: 20,
                    ),
                    child: Text(
                      '$count',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> menu = [
      {"label": "Hadir", "icon": Icons.person_add_alt_1, "count": null, "color": Colors.green},
      {"label": "Sakit", "icon": Icons.sick_outlined, "count": null, "color": Colors.teal},
      {"label": "Izin", "icon": Icons.edit_note, "count": null, "color": Colors.blue},
      {"label": "Cuti", "icon": Icons.luggage_outlined, "count": null, "color": Colors.purple},
      {"label": "ID Card", "icon": Icons.badge_outlined, "count": null, "color": Colors.orange},
      {"label": "Istirahat", "icon": Icons.timer_off_outlined, "count": null, "color": Colors.redAccent},
      {"label": "Lembur", "icon": Icons.access_time_filled, "count": null, "color": Colors.indigo},
      {"label": "Slip Gaji", "icon": Icons.request_page_outlined, "count": null, "color": Colors.brown},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: menu.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        return _menuItem(
          context,
          menu[index]["label"],
          menu[index]["icon"],
          menu[index]["count"],
          menu[index]["color"],
        );
      },
    );
  }
}


// import 'package:flutter/material.dart';

// class MenuGrid extends StatelessWidget {
//   const MenuGrid({super.key});

//   // Widget Item Menu yang modern
//   Widget _menuItem(String label, IconData icon, int? count, Color color) {
//     return GestureDetector(
//       onTap: () {
//         // Implementasi navigasi atau aksi menu
//         print("Menu $label ditekan");
//       },
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               // Kotak Ikon 
//               Container(
//                 width: 75,
//                 height: 75,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.grey.shade200, width: 1),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12.withOpacity(0.05),
//                       blurRadius: 5,
//                       spreadRadius: 1,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Center(child: Icon(icon, size: 38, color: color)),
//               ),
//               // Badge Notifikasi (Count)
//               if (count != null)
//                 Positioned(
//                   right: -5,
//                   top: -5,
//                   child: Container(
//                     padding: const EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: count > 0
//                           ? Colors.green.shade600
//                           : Colors.grey.shade400,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white, width: 2),
//                     ),
//                     constraints: const BoxConstraints(
//                       minWidth: 20,
//                       minHeight: 20,
//                     ),
//                     child: Text(
//                       '$count',
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Text(
//             label,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// // Data menu 
//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, dynamic>> menu = [
//       {
//         "label": "Hadir",
//         "icon": Icons.person_add_alt_1,
//         "count": null,
//         "color": Colors.green,
//       },
//       {
//         "label": "Sakit",
//         "icon": Icons.sick_outlined,
//         "count": null,
//         "color": Colors.teal,
//       },
//       {
//         "label": "Izin",
//         "icon": Icons.edit_note,
//         "count": null,
//         "color": Colors.blue,
//       },
//       {
//         "label": "Cuti",
//         "icon": Icons.luggage_outlined,
//         "count": null,
//         "color": Colors.purple,
//       },
//       {
//         "label": "ID Card",
//         "icon": Icons.badge_outlined,
//         "count": null,
//         "color": Colors.orange,
//       },
//       {
//         "label": "Istirahat",
//         "icon": Icons.timer_off_outlined,
//         "count": null,
//         "color": Colors.redAccent,
//       },
//       {
//         "label": "Lembur",
//         "icon": Icons.access_time_filled,
//         "count": null,
//         "color": Colors.indigo,
//       },
//       {
//         "label": "Slip Gaji",
//         "icon": Icons.request_page_outlined,
//         "count": null,
//         "color": Colors.brown,
//       },
//     ];

//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: menu.length,
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 4, 
//         crossAxisSpacing: 10,
//         mainAxisSpacing: 10,
//         childAspectRatio: 0.85,
//       ),
//       itemBuilder: (context, index) {
//         return _menuItem(
//           menu[index]["label"],
//           menu[index]["icon"],
//           menu[index]["count"],
//           menu[index]["color"],
//         );
//       },
//     );
//   }
// }

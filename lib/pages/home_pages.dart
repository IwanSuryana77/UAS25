import 'package:flutter/material.dart';
import 'package:absenin_app/pages/bottom_navbar.dart';
import '../widgets/header_profile.dart';
import '../widgets/absen_card.dart';
import '../widgets/menu_grid.dart';

class AppColors {
  static const primary = Color(0xFF2D82F4);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildPage(),
      ),

      bottomNavigationBar: BottomNavbar(
        index: index,
        onTap: (i) => setState(() => index = i),
      ),
    );
  }

  Widget _buildPage() {
    switch (index) {
      case 0:
        return _dashboard();
      default:
        return const Center(child: Text("Halaman belum dibuat"));
    }
  }

  // Dhascoard
  Widget _dashboard() {
    const double headerHeight = 180;
    final absenCard = AbsenCard(backgroundColor: null);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: headerHeight,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/header.jpg"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: HeaderProfile(),
                ),
              ),

              Positioned(
                top: headerHeight - 60,
                left: 16,
                right: 16,
                child: absenCard,
              ),
            ],
          ),

         
          const SizedBox(height: 240),

          //header benner scroll
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _headerAsset("assets/images/safety.jpg"),
                const SizedBox(width: 12),
                _headerAsset("assets/images/work.jpg"),
                const SizedBox(width: 12),
                _headerAsset("assets/images/fokus.jpg"),
              ],
            ),
          ),

          const SizedBox(height: 24),

          //menu utama
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Menu Utama",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                MenuGrid(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //header asset 
  Widget _headerAsset(String assetPath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        assetPath,
        width: 280,
        fit: BoxFit.cover,
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:absenin_app/pages/bottom_navbar.dart';
// import '../widgets/header_profile.dart';
// import '../widgets/absen_card.dart';
// import '../widgets/menu_grid.dart';

// class AppColors {
//   static const primary = Color(0xFF2D82F4);
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int index = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(bottom: false, child: _buildPage()),
//       bottomNavigationBar: BottomNavbar(
//         index: index,
//         onTap: (i) => setState(() => index = i),
//       ),
//     );
//   }

//   Widget _buildPage() {
//     switch (index) {
//       case 0:
//         return _dashboard();
//       default:
//         return const Center(child: Text("Halaman belum dibuat"));
//     }
//   }

//   // DASHBOARD
//   Widget _dashboard() {
//     const double headerHeight = 180;
//     final absenCard = AbsenCard(backgroundColor: null);

//     return SingleChildScrollView(
//       padding: const EdgeInsets.only(bottom: 70),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               // Header dengan background image
//               Container(
//                 height: headerHeight,
//                 width: double.infinity,
//                 decoration: const BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage("assets/images/header.jpg"),
//                     fit: BoxFit.cover,
//                   ),
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(30),
//                     bottomRight: Radius.circular(30),
//                   ),
//                 ),
//                 child: const Padding(
//                   padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
//                   child: HeaderProfile(),
//                 ),
//               ),


//             // JARAK SETELAH CARD ABSEN
//       const SizedBox(height: 120),

//       // ===== HEADER ASSET SCROLL KE SAMPING =====
//       SizedBox(
//         height: 110,
//         child: ListView(
//           scrollDirection: Axis.horizontal,
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           children: [
//             _headerAsset("assets/images/header.jng"),
//             const SizedBox(width: 12),
//             _headerAsset("assets/images/header.jng"),
//             const SizedBox(width: 12),
//             _headerAsset("assets/images/header.jng"),
//           ],
//         ),
//       ),

// const SizedBox(height: 20),

//               // TURUNKAN CARD
//               Positioned(
//                 top: headerHeight - 60,
//                 left: 16,
//                 right: 16,
//                 child: absenCard,
//               ),
//             ],
//           ),

//           // TAMBAH JARAK AGAR MENU TURUN
//           const SizedBox(height: 230),

//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Text(
//                   "Menu Utama",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 12),
//                 MenuGrid(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _headerAsset(String assetPath) {
//     return Container(
//       width: 100,
//       height: 100,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         image: DecorationImage(
//           image: AssetImage(assetPath),
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:absenin_app/pages/bottom_navbar.dart';
// import '../widgets/header_profile.dart';
// import '../widgets/absen_card.dart';
// import '../widgets/menu_grid.dart';

// class AppColors {
//   static const primary = Color(0xFF2D82F4);
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int index = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(bottom: false, child: _buildPage()),
//       // Pastikan BottomNavbar adalah widget yang valid
//       bottomNavigationBar: BottomNavbar(
//         index: index,
//         onTap: (i) => setState(() => index = i),
//       ),
//     );
//   }

//   Widget _buildPage() {
//     switch (index) {
//       case 0:
//         return _dashboard();
//       default:
//         return const Center(child: Text("Halaman belum dibuat"));
//     }
//   }

//   // DASHBOARD
//   Widget _dashboard() {
//     const double headerHeight = 180;
//     final absenCard = AbsenCard(backgroundColor: null);

//     return SingleChildScrollView(
//       padding: const EdgeInsets.only(bottom: 70),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               Container(
//                 height: headerHeight,
//                 width: double.infinity,
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xFF2D82F4),
//                       Color(0xFF4FA0F4),
//                       Color(0xFF6AB6F4),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(30),
//                     bottomRight: Radius.circular(30),
//                   ),
//                 ),
//                 child: const Padding(
//                   padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
//                   child: HeaderProfile(),
//                 ),
//               ),

//               // TURUNKAN CARD
//               Positioned(
//                 top: headerHeight - 60,
//                 left: 16,
//                 right: 16,
//                 child: absenCard,
//               ),
//             ],
//           ),

//           // TAMBAH JARAK AGAR MENU TURUN
//           const SizedBox(height: 230),

//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Text(
//                   "Menu Utama",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 12),
//                 MenuGrid(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:absenin_app/pages/bottom_navbar.dart';
// import '../widgets/header_profile.dart';
// import '../widgets/absen_card.dart';
// import '../widgets/menu_grid.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class AppColors {
//   static const primary = Color(0xFF2D82F4);
// }

// class _HomePageState extends State<HomePage> {
//   int index = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(child: _buildPage()),
//       bottomNavigationBar: BottomNavbar(
//         index: index,
//         onTap: (i) => setState(() => index = i),
//       ),
//     );
//   }

//   Widget _buildPage() {
//     switch (index) {
//       case 0:
//         return _dashboard();
//       default:
//         return const Center(child: Text("Halaman belum dibuat"));
//     }
//   }

//   // DASHBOARD
//   Widget _headerContent() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.primary,
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.12),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           const HeaderProfile(),
//           const SizedBox(height: 16),
//           AbsenCard(backgroundColor: const Color.fromARGB(255, 15, 117, 250)),
//         ],
//       ),
//     );
//   }

//   Widget _dashboard() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _headerContent(),
//           const SizedBox(height: 24),
//           const Text(
//             "Menu Utama",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 12),
//           const MenuGrid(), // Widget yang sudah dipisah
//         ],
//       ),
//     );
//   }
// }

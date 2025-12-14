import 'package:absenin_app/pages/home_pages.dart' hide AppColors;
import 'package:absenin_app/widgets/absen_card.dart' show AppColors;
import 'package:flutter/material.dart';

class HeaderProfile extends StatelessWidget {
  const HeaderProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -37), 
      child: Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Colors.white, Color(0xFFE3F1FF)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(2),
                  child: const CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      color: AppColors.primary,
                      size: 26,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  "Giantarra Staff",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

            // Icon Notifikasi
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none,
                color: AppColors.primary,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




// import 'package:absenin_app/pages/home_pages.dart';
// import 'package:flutter/material.dart';

// class HeaderProfile extends StatelessWidget {
//   const HeaderProfile({super.key});

//   @override
// Widget build(BuildContext context) {
//   return Padding(
//     padding: const EdgeInsets.only(bottom: 18), 
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // AVATAR
//             Container(
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 gradient: const LinearGradient(
//                   colors: [Colors.white, Color(0xFFE3F1FF)],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.12),
//                     blurRadius: 6,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//               ),
//               padding: const EdgeInsets.all(2),
//               child: const CircleAvatar(
//                 radius: 24,
//                 backgroundColor: Colors.white,
//                 child: Icon(Icons.person, color: AppColors.primary, size: 26),
//               ),
//             ),

//             const SizedBox(width: 12),

//             // TEXT PROFILE
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: const [
//                 Text(
//                   "Staff",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                     color: Colors.white,
//                   ),
//                 ),
//                 SizedBox(height: 2),
//                 Text(
//                   "Staff Design",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.white70,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),

//         // NOTIFIKASI
//         Stack(
//           clipBehavior: Clip.none,
//           children: [
//             Container(
//               padding: const EdgeInsets.all(6),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.15),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.notifications_none,
//                 size: 24,
//                 color: Colors.white,
//               ),
//             ),

//             // Positioned(
//             //   top: -5,
//             //   right: -1,
//             //   child: Container(
//             //     width: 10,
//             //     height: 10,
//             //     decoration: const BoxDecoration(
//             //       color: Colors.redAccent,
//             //       shape: BoxShape.circle,
//             //     ),
//             //   ),
//             // ),
//           ],
//         ),
//       ],
//     ),
//   );
// }
// }
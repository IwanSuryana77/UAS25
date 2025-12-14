import 'package:flutter/material.dart';

class NotificationHistoryPage extends StatelessWidget {
  const NotificationHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Notifikasi"),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notificationList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = notificationList[index];
          return _notificationCard(item);
        },
      ),
    );
  }

  // ================= CARD NOTIFIKASI =================
  Widget _notificationCard(NotificationItem item) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: item.isRead ? Colors.white : Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ICON
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.icon,
              color: Colors.blue,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          // CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        item.isRead ? FontWeight.w500 : FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.message,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= MODEL =================
class NotificationItem {
  final String title;
  final String message;
  final String time;
  final IconData icon;
  final bool isRead;

  NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    this.isRead = false,
  });
}

// ================= DUMMY DATA =================
final List<NotificationItem> notificationList = [
  NotificationItem(
    title: "Absensi Berhasil",
    message: "Kamu berhasil melakukan absen masuk hari ini",
    time: "Hari ini • 08:01",
    icon: Icons.check_circle,
  ),
  NotificationItem(
    title: "Pengajuan Disetujui",
    message: "Pengajuan cuti kamu telah disetujui",
    time: "Kemarin • 15:30",
    icon: Icons.assignment_turned_in,
    isRead: true,
  ),
  NotificationItem(
    title: "Pengingat Absen",
    message: "Jangan lupa absen pulang hari ini",
    time: "Kemarin • 16:55",
    icon: Icons.notifications,
  ),
];

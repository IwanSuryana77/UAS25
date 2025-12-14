import 'package:flutter/material.dart';


class AppColors {
  static const primary = Color(0xFF0A73FF);
  static const accent = Color(0xFF2EC4B6);
  static const danger = Color(0xFFFF6B6B);
  static const warning = Color(0xFFFFA629);
}
class BottomNavbar extends StatefulWidget {
  final int index;
  final Function(int) onTap;

  const BottomNavbar({super.key, required this.index, required this.onTap});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(BottomNavbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      _animationController.forward().then(
        (_) => _animationController.reverse(),
      );
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(Icons.home_outlined, "Beranda", 0),
          _item(Icons.feed_outlined, "Pengajuan", 1),
          _item(Icons.history, "Riwayat", 2),
          _item(Icons.person_outline, "Akun", 3),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, int i) {
    final bool isSelected = widget.index == i;
    final Color iconColor = isSelected ? AppColors.primary : Colors.grey;
    final double iconSize = isSelected ? 28 : 24;

    Widget iconWidget = Icon(
      icon,
      key: ValueKey<bool>(isSelected),
      color: iconColor,
      size: iconSize,
    );

    if (isSelected) {
      iconWidget = ScaleTransition(
        scale: _scaleAnimation,
        child: iconWidget,
      );
    }

    return GestureDetector(
      onTap: () => widget.onTap(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: iconWidget,
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: iconColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';

class NavItem {
  final IconData icon;
  final String label;
  const NavItem({required this.icon, required this.label});
}

/// Floating liquid-glass navigation bar.
class FloatingNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    NavItem(icon: Icons.home_rounded,          label: 'Home'),
    NavItem(icon: Icons.menu_book_rounded,     label: 'Learn'),
    NavItem(icon: Icons.add,                   label: 'Lab'),
    NavItem(icon: Icons.bar_chart_rounded,     label: 'Impact'),
    NavItem(icon: Icons.person_rounded,        label: 'Profile'),
  ];

  const FloatingNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
      child: LiquidGlassLayer(
        settings: const LiquidGlassSettings(
          thickness: 14,
          blur: 8,
          lightIntensity: 0.65,
          glassColor: Color(0x35FFFFFF),
        ),
        child: LiquidGlass(
          shape: LiquidRoundedRectangle(borderRadius: 40),
          child: SizedBox(
            height: 68,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_items.length, (i) {
                if (i == 2) return _buildCenterFab();
                return _buildNavItem(i);
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final selected = currentIndex == index;
    final item = _items[index];
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.purpleAccent.withOpacity(0.18)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                size: 22,
                color: selected ? AppColors.purpleAccent : Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              item.label,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? AppColors.purpleAccent : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterFab() {
    return GestureDetector(
      onTap: () => onTap(2),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Color(0x18FFFFFF),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: LiquidGlass(
          shape: LiquidOval(),
          child: const SizedBox(
            width: 52,
            height: 52,
            child: Icon(Icons.add, color: AppColors.purpleAccent, size: 28),
          ),
        ),
      ),
    );
  }
}

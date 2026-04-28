import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../theme/app_theme.dart';

class NotificationItem {
  final String title;
  final String body;
  final String time;
  const NotificationItem({required this.title, required this.body, required this.time});
}

final _kDefaultNotifications = [
  const NotificationItem(
    title: 'Ready for your next step, Olivia?',
    body: 'Your Photosynthesis lesson is waiting.',
    time: '9:41 AM',
  ),
  const NotificationItem(
    title: 'New Case Study available!',
    body: 'Solar Energy in Rural Rajasthan — check it out.',
    time: '8:15 AM',
  ),
  const NotificationItem(
    title: '🔥 12-Day Streak!',
    body: 'Keep it up — you\'re on a roll.',
    time: 'Yesterday',
  ),
];

void showNotificationOverlay(BuildContext context) {
  Navigator.of(context).push(
    PageRouteBuilder(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.25),
      pageBuilder: (_, __, ___) => const _NotificationOverlay(),
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -1),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        );
      },
    ),
  );
}

class _NotificationOverlay extends StatefulWidget {
  const _NotificationOverlay();

  @override
  State<_NotificationOverlay> createState() => _NotificationOverlayState();
}

class _NotificationOverlayState extends State<_NotificationOverlay> {
  late List<NotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(_kDefaultNotifications);
  }

  void _removeAt(int index) {
    setState(() => _items.removeAt(index));
  }

  void _clearAll() {
    setState(() => _items.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(color: Colors.transparent),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: LiquidGlassLayer(
                settings: const LiquidGlassSettings(
                  thickness: 12,
                  blur: 8,
                  lightIntensity: 0.6,
                  glassColor: Color(0x35FFFFFF),
                ),
                child: LiquidGlass(
                  shape: LiquidRoundedRectangle(borderRadius: 28),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.of(context).pop(),
                                  child: const Icon(Icons.arrow_back_rounded,
                                      color: AppColors.textDark, size: 22),
                                ),
                                const SizedBox(width: 12),
                                Text('Notifications',
                                    style: AppTextStyles.heading(fontSize: 20)),
                              ],
                            ),
                            if (_items.isNotEmpty)
                              GestureDetector(
                                onTap: _clearAll,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.purpleAccent.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: AppColors.purpleAccent.withOpacity(0.3),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    'Clear all',
                                    style: GoogleFonts.shantellSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.purpleAccent,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Notification list or empty state
                        if (_items.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            child: Center(
                              child: Text(
                                'No notifications',
                                style: GoogleFonts.shantellSans(
                                  fontSize: 14,
                                  color: AppColors.textMid.withOpacity(0.5),
                                ),
                              ),
                            ),
                          )
                        else
                          AnimatedList(
                            key: GlobalKey<AnimatedListState>(),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            initialItemCount: _items.length,
                            itemBuilder: (context, index, animation) {
                              if (index >= _items.length) return const SizedBox();
                              return _SwipeableNotification(
                                key: ValueKey(_items[index].title),
                                item: _items[index],
                                animation: animation,
                                onDismissed: () => _removeAt(index),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeableNotification extends StatelessWidget {
  final NotificationItem item;
  final Animation<double> animation;
  final VoidCallback onDismissed;

  const _SwipeableNotification({
    super.key,
    required this.item,
    required this.animation,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    return SizeTransition(
      sizeFactor: animation,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Dismissible(
          key: ValueKey(item.title),
          direction: DismissDirection.startToEnd, // swipe right
          onDismissed: (_) => onDismissed(),
          background: Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 20),
            decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.delete_outline_rounded,
                color: Colors.redAccent, size: 24),
          ),
          child: _NotificationCard(item: item),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationItem item;
  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.72),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.9), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: GoogleFonts.shantellSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.body,
                  style: GoogleFonts.shantellSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textMid,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            item.time,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: AppColors.textMid.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}

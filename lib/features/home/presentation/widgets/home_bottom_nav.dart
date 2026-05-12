import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/routes/route_names.dart';

enum HomeNavTab { home, activeMess, history, profile }

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key, required this.currentTab});

  final HomeNavTab currentTab;

  static const _white = Color(0xFFFFFFFF);
  static const _secondary = Color(0xFF7E6F67);
  static const _orange = Color(0xFFF66E14);
  static const _orangeDark = Color(0xFFE66B1A);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 96,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 53,
                padding: const EdgeInsets.fromLTRB(10, 5, 10, 6),
                decoration: const BoxDecoration(
                  color: _white,
                  border: Border(top: BorderSide(color: Color(0xFFFDFCFC))),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x12000000),
                      offset: Offset(0, -2),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _NavItem(
                        icon: Icons.home_outlined,
                        label: 'Home',
                        isActive: currentTab == HomeNavTab.home,
                        onTap: () => _goTo(context, HomeNavTab.home),
                      ),
                    ),
                    Expanded(
                      child: _NavItem(
                        icon: Icons.restaurant_menu_rounded,
                        label: 'Active Mess',
                        isActive: currentTab == HomeNavTab.activeMess,
                        onTap: () => _goTo(context, HomeNavTab.activeMess),
                      ),
                    ),
                    const SizedBox(width: 92),
                    Expanded(
                      child: _NavItem(
                        icon: Icons.history_rounded,
                        label: 'History',
                        isActive: currentTab == HomeNavTab.history,
                        onTap: () => _goTo(context, HomeNavTab.history),
                      ),
                    ),
                    Expanded(
                      child: _NavItem(
                        icon: Icons.person_outline_rounded,
                        label: 'Profile',
                        isActive: currentTab == HomeNavTab.profile,
                        onTap: () => _goTo(context, HomeNavTab.profile),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(top: -5, child: _CenterNavItem()),
          ],
        ),
      ),
    );
  }

  void _goTo(BuildContext context, HomeNavTab tab) {
    if (tab == currentTab) {
      return;
    }

    final route = switch (tab) {
      HomeNavTab.home => RouteNames.home,
      HomeNavTab.activeMess => RouteNames.activeMess,
      HomeNavTab.history => RouteNames.history,
      HomeNavTab.profile => RouteNames.profile,
    };

    context.go(route);
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isActive,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? HomeBottomNav._orange : HomeBottomNav._secondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              height: 1,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _CenterNavItem extends StatelessWidget {
  const _CenterNavItem();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 92,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [HomeBottomNav._orange, HomeBottomNav._orangeDark],
                stops: [0.32, 0.87],
              ),
              border: Border.all(color: HomeBottomNav._white, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26F97316),
                  blurRadius: 14,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.qr_code_scanner_rounded,
              size: 28,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'QR Scan',
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: HomeBottomNav._orange,
            ),
          ),
        ],
      ),
    );
  }
}

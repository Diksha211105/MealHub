import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/core/constants/app_assets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    this.userName = 'Diksha',
    this.notificationCount = 8,
  });

  final String userName;
  final int notificationCount;

  static const _bg = Color(0xFFFBFAF9);
  static const _white = Color(0xFFFFFFFF);
  static const _black = Color(0xFF000000);
  static const _grey = Color(0xFF9E9E9E);
  static const _muted = Color(0xFF7E6F67);
  static const _soft = Color(0xFFF3F0ED);
  static const _red = Color(0xFFEF4444);
  static const _orange1 = Color(0xFFF97316);
  static const _orange2 = Color(0xFFFF9A3D);
  static const _yellow = Color(0xFFFDD835);
  static const _orangeChip = Color(0xFFFEEADC);
  static const _yellowChip = Color(0xFFFFF4D6);
  static const _blueChip = Color(0xFFE7EEFF);
  static const _shadow = Color(0x1A000000);

  static const _items = <_MessData>[
    _MessData(),
    _MessData(),
    _MessData(),
    _MessData(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                children: [
                  _Header(
                    userName: userName,
                    notificationCount: notificationCount,
                  ),
                  const SizedBox(height: 12),
                  const _SearchRow(),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Text(
                      'All Mess Near You',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1,
                        color: _black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final item in _items) ...[
                    _MessCard(data: item),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
            const _BottomBar(),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.userName,
    required this.notificationCount,
  });

  final String userName;
  final int notificationCount;

  @override
  Widget build(BuildContext context) {
    final badge = notificationCount > 9 ? '9+' : '$notificationCount';

    return Padding(
      padding: EdgeInsets.zero,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Good Morning, $userName',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1,
                        color: HomeScreen._black,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Image.asset(
                      AppAssets.waveIcon,
                      width: 18,
                      height: 18,
                      filterQuality: FilterQuality.high,
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  'Find your mess today',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1,
                    color: HomeScreen._grey,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: HomeScreen._soft,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: HomeScreen._black,
                  ),
                ),
              ),
              Positioned(
                top: -2,
                right: -3,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: HomeScreen._red,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    badge,
                    style: GoogleFonts.poppins(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                      height: 1,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SearchRow extends StatelessWidget {
  const _SearchRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: HomeScreen._white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: HomeScreen._grey, width: 1),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: HomeScreen._grey.withValues(alpha: 0.85),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Search mess by name or location...',
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1,
                        color: HomeScreen._grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [HomeScreen._orange1, HomeScreen._orange2],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(
                Icons.tune_rounded,
                size: 20,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessCard extends StatelessWidget {
  const _MessCard({required this.data});

  final _MessData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: HomeScreen._white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: HomeScreen._shadow,
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: SizedBox(
              height: 160,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    AppAssets.thaliImage,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 64,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x00000000),
                            Color(0x4D000000),
                            Color(0xB51A1A1A),
                            Color(0x00333333),
                          ],
                          stops: [0, 0.33, 0.51, 0.70],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 8,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                data.name,
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  height: 1,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                data.address,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  height: 1,
                                  color: const Color(0xFFE8E1DA),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 18,
                              color: HomeScreen._yellow,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              data.rating,
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                height: 1,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _MenuChip(
                            text: data.lunchMenu,
                            icon: Icons.wb_sunny_rounded,
                          ),
                          _MenuChip(
                            text: data.dinnerMenu,
                            icon: Icons.nightlight_round,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.favorite_border_rounded,
                      size: 24,
                      color: HomeScreen._black,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _TimeChip(
                        text: 'Day + Night',
                        backgroundColor: HomeScreen._orangeChip,
                        icon: Icons.wb_sunny_rounded,
                        gradientText: true,
                      ),
                      SizedBox(width: 6),
                      _TimeChip(
                        text: 'Day Only',
                        backgroundColor: HomeScreen._yellowChip,
                        icon: Icons.wb_sunny_rounded,
                        textColor: Color(0xFFE0A525),
                      ),
                      SizedBox(width: 6),
                      _TimeChip(
                        text: 'Day Only',
                        backgroundColor: HomeScreen._blueChip,
                        icon: Icons.nightlight_round,
                        textColor: Color(0xFF4F7DF0),
                      ),
                    ],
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

class _MenuChip extends StatelessWidget {
  const _MenuChip({
    required this.text,
    required this.icon,
  });

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 132, minHeight: 28),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: HomeScreen._soft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.wb_sunny_rounded,
            size: 14,
            color: Color(0xFFCC9A18),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              height: 1,
              color: HomeScreen._black,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({
    required this.text,
    required this.backgroundColor,
    required this.icon,
    this.textColor,
    this.gradientText = false,
  });

  final String text;
  final Color backgroundColor;
  final IconData icon;
  final Color? textColor;
  final bool gradientText;

  @override
  Widget build(BuildContext context) {
    final iconColor = textColor ?? const Color(0xFFCC9A18);

    Widget textWidget = Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        height: 1,
        color: textColor ?? HomeScreen._black,
      ),
    );

    if (gradientText) {
      textWidget = ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0xFFF66E14), Color(0xFFE66B1A)],
          stops: [0.32, 0.87],
        ).createShader(bounds),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            height: 1,
            color: Colors.white,
          ),
        ),
      );
    }

    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: icon == Icons.nightlight_round
                ? (textColor ?? HomeScreen._black)
                : iconColor,
          ),
          const SizedBox(width: 3),
          textWidget,
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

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
                height: 66,
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
                decoration: const BoxDecoration(
                  color: HomeScreen._white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x12000000),
                      offset: Offset(0, -2),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: _NavItem(
                          icon: Icons.home_outlined,
                          label: 'Home',
                          isActive: true,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: _NavItem(
                          icon: Icons.restaurant_menu_rounded,
                          label: 'Active Mess',
                        ),
                      ),
                    ),
                    SizedBox(width: 92),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: _NavItem(
                          icon: Icons.history_rounded,
                          label: 'History',
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: _NavItem(
                          icon: Icons.person_outline_rounded,
                          label: 'Profile',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              top: 0,
              child: _CenterNavItem(),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? HomeScreen._orange1 : HomeScreen._muted;

    return SizedBox(
      width: 66,
      child: SizedBox(
        height: 46,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 28,
              color: color,
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 14,
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    color: color,
                  ),
                ),
              ),
            ),
          ],
        ),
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
      child: SizedBox(
        height: 89,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [HomeScreen._orange1, HomeScreen._orange2],
                ),
                border: Border.all(
                  color: HomeScreen._white,
                  width: 2,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x26F97316),
                    blurRadius: 14,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.qr_code_scanner_rounded,
                  size: 29,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 5),
            SizedBox(
              height: 14,
              child: Align(
                alignment: Alignment.topCenter,
                child: Text(
                  'QR Scan',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    height: 1,
                    color: HomeScreen._orange1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessData {
  const _MessData({
    this.name = 'Annapurna Mess',
    this.address = 'Near College Gate, Pune',
    this.rating = '4.5',
    this.lunchMenu = 'Dal Rice + Roti',
    this.dinnerMenu = 'Paneer Roti',
  });

  final String name;
  final String address;
  final String rating;
  final String lunchMenu;
  final String dinnerMenu;
}

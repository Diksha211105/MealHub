import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/core/constants/app_assets.dart';
import 'package:mealhub/features/home/presentation/widgets/home_bottom_nav.dart';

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
  static const _orange1 = Color(0xFFF66E14);
  static const _orange2 = Color(0xFFE66B1A);
  static const _yellow = Color(0xFFF6C90E);
  static const _orangeChip = Color(0xFFFEEADC);
  static const _yellowChip = Color(0xFFFCF4DA);
  static const _blueChip = Color(0xFFE2ECFE);
  static const _blueText = Color(0xFF2563EB);
  static const _yellowText = Color(0xFFCA8A04);
  static const _shadow = Color(0x1A000000);

  static const _items = <_MessData>[
    _MessData(
      name: 'Annapurna Mess',
      rating: '4.5',
      lunchMenu: 'Dal Rice + Roti',
      dinnerMenu: 'Paneer Roti',
    ),
    _MessData(
      name: 'Annapurna Mess',
      rating: '4.5',
      lunchMenu: 'Dal Rice + Roti',
      dinnerMenu: 'Paneer Roti',
    ),
    _MessData(
      name: 'Annapurna Mess',
      rating: '4.5',
      lunchMenu: 'Dal Rice + Roti',
      dinnerMenu: 'Paneer Roti',
    ),
    _MessData(
      name: 'Annapurna Mess',
      rating: '4.5',
      lunchMenu: 'Dal Rice + Roti',
      dinnerMenu: 'Paneer Roti',
    ),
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
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
                children: [
                  _Header(
                    userName: userName,
                    notificationCount: notificationCount,
                  ),
                  const SizedBox(height: 8),
                  const _SearchRow(),
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.only(left: 1),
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
                    const SizedBox(height: 16),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
            const HomeBottomNav(currentTab: HomeNavTab.home),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.userName, required this.notificationCount});

  final String userName;
  final int notificationCount;

  @override
  Widget build(BuildContext context) {
    final badge = notificationCount > 9 ? '9+' : '$notificationCount';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Good Morning, $userName',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                          color: HomeScreen._black,
                        ),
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
                const SizedBox(height: 2),
                Text(
                  'Find your mess today',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                    color: HomeScreen._grey,
                  ),
                ),
              ],
            ),
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                color: HomeScreen._soft,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.notifications_none_rounded,
                  size: 28,
                  color: HomeScreen._black,
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: HomeScreen._red,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  badge,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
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
    );
  }
}

class _SearchRow extends StatelessWidget {
  const _SearchRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 37,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: HomeScreen._white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: HomeScreen._grey),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  size: 16,
                  color: HomeScreen._grey.withValues(alpha: 0.9),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Search mess by name or location...',
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: HomeScreen._grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 39,
          height: 39,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [HomeScreen._orange1, HomeScreen._orange2],
              stops: [0.32, 0.87],
            ),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(Icons.tune_rounded, color: Colors.white, size: 18),
        ),
      ],
    );
  }
}

class _MessCard extends StatelessWidget {
  const _MessCard({required this.data});

  final _MessData data;

  @override
  Widget build(BuildContext context) {
    return Container(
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
              height: 155,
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
                      height: 74,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x00000000),
                            Color(0x4A000000),
                            Color(0xC0000000),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 3,
                    right: 5,
                    bottom: 6,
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
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  height: 1.1,
                                  color: Colors.white,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                data.address,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w300,
                                  height: 1.1,
                                  color: const Color(0xFFE8E1DA),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 7, 6, 6),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: _MenuChip(
                              text: data.lunchMenu,
                              assetIcon: AppAssets.vegIcon,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _MenuChip(
                              text: data.dinnerMenu,
                              icon: Icons.nightlight_round,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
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
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            height: 1,
                            color: HomeScreen._black,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const _TimeChip(
                      text: 'Day + Night',
                      backgroundColor: HomeScreen._orangeChip,
                      textColor: HomeScreen._orange1,
                    ),
                    const SizedBox(width: 10),
                    const _TimeChip(
                      text: 'Day Only',
                      backgroundColor: HomeScreen._yellowChip,
                      textColor: HomeScreen._yellowText,
                    ),
                    const SizedBox(width: 10),
                    const _TimeChip(
                      text: 'Day Only',
                      backgroundColor: HomeScreen._blueChip,
                      textColor: HomeScreen._blueText,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 24,
                        height: 24,
                      ),
                      icon: const Icon(
                        Icons.favorite_border_rounded,
                        size: 24,
                        color: HomeScreen._black,
                      ),
                    ),
                  ],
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
  const _MenuChip({required this.text, this.assetIcon, this.icon});

  final String text;
  final String? assetIcon;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final iconWidget = assetIcon != null
        ? Image.asset(assetIcon!, width: 14, height: 14, fit: BoxFit.contain)
        : Icon(icon ?? Icons.nightlight_round, size: 14, color: const Color(0xFFF2C94C));

    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: HomeScreen._soft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          iconWidget,
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                height: 1,
                color: HomeScreen._black,
              ),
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
    required this.textColor,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          height: 1,
          color: textColor,
        ),
      ),
    );
  }
}

class _MessData {
  const _MessData({
    required this.name,
    required this.rating,
    required this.lunchMenu,
    required this.dinnerMenu,
    this.address = 'Near College Gate, Pune',
  });

  final String name;
  final String address;
  final String rating;
  final String lunchMenu;
  final String dinnerMenu;
}

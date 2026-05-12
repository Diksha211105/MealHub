import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/core/constants/app_assets.dart';
import 'package:mealhub/features/home/presentation/widgets/home_bottom_nav.dart';

class ActiveMessScreen extends StatelessWidget {
  const ActiveMessScreen({super.key});

  static const _bg = Color(0xFFFBFAF9);
  static const _white = Color(0xFFFFFFFF);
  static const _black = Color(0xFF000000);
  static const _secondary = Color(0xFF7E6F67);
  static const _soft = Color(0xFFF3F0ED);
  static const _orange = Color(0xFFF97415);
  static const _orangeSoft = Color(0xFFFEEADC);
  static const _green = Color(0xFF16A378);
  static const _greenSoft = Color(0xFFDEF6E7);
  static const _successCard = Color(0xFFE8F9EF);
  static const _progressTrack = Color(0xFFF0ECE8);
  static const _shadow = Color(0x1A000000);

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
                padding: const EdgeInsets.fromLTRB(13, 22, 13, 12),
                children: const [
                  _Title(),
                  SizedBox(height: 18),
                  _MessSummaryCard(),
                  SizedBox(height: 18),
                  _RemainingMealsCard(),
                  SizedBox(height: 17),
                  _ExpiryCard(),
                  SizedBox(height: 17),
                  _TodayStatusCard(),
                  SizedBox(height: 17),
                  _CurrentPlanCard(),
                  SizedBox(height: 28),
                ],
              ),
            ),
            const HomeBottomNav(currentTab: HomeNavTab.activeMess),
          ],
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Active Mess',
      style: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.1,
        color: ActiveMessScreen._black,
        letterSpacing: 0.6,
      ),
    );
  }
}

class _MessSummaryCard extends StatelessWidget {
  const _MessSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox(
              width: 66,
              height: 66,
              child: Image.asset(
                AppAssets.thaliImage,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Annapurna Mess',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ActiveMessScreen._black,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: ActiveMessScreen._secondary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Near College Gate, Pune',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ActiveMessScreen._secondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            height: 21,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: ActiveMessScreen._greenSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              'Active',
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: ActiveMessScreen._green,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RemainingMealsCard extends StatelessWidget {
  const _RemainingMealsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _SectionTitle('Remaining Meals'),
          SizedBox(height: 20),
          _MealProgressRow(label: 'Fixed Meals', value: '18/30', progress: 0.60),
          SizedBox(height: 18),
          _MealProgressRow(label: 'Flexible Meals', value: '16/30', progress: 0.53),
        ],
      ),
    );
  }
}

class _MealProgressRow extends StatelessWidget {
  const _MealProgressRow({
    required this.label,
    required this.value,
    required this.progress,
  });

  final String label;
  final String value;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ActiveMessScreen._secondary,
              ),
            ),
            const Spacer(),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ActiveMessScreen._black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor: ActiveMessScreen._progressTrack,
            valueColor: const AlwaysStoppedAnimation<Color>(
              ActiveMessScreen._orange,
            ),
          ),
        ),
      ],
    );
  }
}

class _ExpiryCard extends StatelessWidget {
  const _ExpiryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Subscription Expiry',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ActiveMessScreen._secondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '2 April 2026',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ActiveMessScreen._black,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 20,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: ActiveMessScreen._orangeSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.alarm_outlined,
                  size: 12,
                  color: ActiveMessScreen._orange,
                ),
                const SizedBox(width: 4),
                Text(
                  '0 days left',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: ActiveMessScreen._orange,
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

class _TodayStatusCard extends StatelessWidget {
  const _TodayStatusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 17),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle('Today’s Meal Status'),
          const SizedBox(height: 13),
          Row(
            children: const [
              Expanded(
                child: _StatusTile(
                  backgroundColor: ActiveMessScreen._successCard,
                  icon: Icons.wb_sunny_outlined,
                  label: 'Lunch',
                  statusIcon: '✅',
                  status: 'Done',
                ),
              ),
              SizedBox(width: 13),
              Expanded(
                child: _StatusTile(
                  backgroundColor: ActiveMessScreen._soft,
                  icon: Icons.nightlight_round,
                  label: 'Dinner',
                  statusIcon: '⏳',
                  status: 'Pending',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusTile extends StatelessWidget {
  const _StatusTile({
    required this.backgroundColor,
    required this.icon,
    required this.label,
    required this.statusIcon,
    required this.status,
  });

  final Color backgroundColor;
  final IconData icon;
  final String label;
  final String statusIcon;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF84C341)),
          const SizedBox(height: 10),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: ActiveMessScreen._black,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                statusIcon,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                status,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ActiveMessScreen._black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurrentPlanCard extends StatelessWidget {
  const _CurrentPlanCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            height: 21,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: ActiveMessScreen._orangeSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              'Day + Night',
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: ActiveMessScreen._orange,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Text(
            'Current Plan',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: ActiveMessScreen._secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: ActiveMessScreen._black,
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: ActiveMessScreen._white,
    borderRadius: BorderRadius.circular(14),
    boxShadow: const [
      BoxShadow(
        color: ActiveMessScreen._shadow,
        offset: Offset(0, 4),
        blurRadius: 4,
      ),
    ],
  );
}

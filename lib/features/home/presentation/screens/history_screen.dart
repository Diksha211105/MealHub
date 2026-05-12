import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/features/home/presentation/widgets/home_bottom_nav.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static const _bg = Color(0xFFFBFAF9);
  static const _white = Color(0xFFFFFFFF);
  static const _black = Color(0xFF000000);
  static const _secondary = Color(0xFF7E6F67);
  static const _soft = Color(0xFFF3F0ED);
  static const _orange = Color(0xFFF66E14);
  static const _orangeDark = Color(0xFFE66B1A);
  static const _green = Color(0xFF16A378);
  static const _greenSoft = Color(0xFFDEF6E7);
  static const _shadow = Color(0x1A000000);

  static const _filters = <String>['All', 'Mar 2026', 'Feb 2026', 'Jan 2026'];

  static const _items = <_HistoryItem>[
    _HistoryItem(),
    _HistoryItem(),
    _HistoryItem(),
    _HistoryItem(),
    _HistoryItem(),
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
                padding: const EdgeInsets.fromLTRB(11, 22, 11, 12),
                children: [
                  Text(
                    'Meal History',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                      color: _black,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 34,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _filters.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 9),
                      itemBuilder: (context, index) {
                        final isSelected = index == 0;
                        return _FilterChip(
                          label: _filters[index],
                          isSelected: isSelected,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 21),
                  for (final item in _items) ...[
                    _HistoryCard(item: item),
                    const SizedBox(height: 15),
                  ],
                  const SizedBox(height: 18),
                ],
              ),
            ),
            const HomeBottomNav(currentTab: HomeNavTab.history),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: label == 'All' ? 16 : 14),
      decoration: BoxDecoration(
        gradient: isSelected
            ? const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [HistoryScreen._orange, HistoryScreen._orangeDark],
                stops: [0.32, 0.87],
              )
            : null,
        color: isSelected ? null : HistoryScreen._soft,
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : HistoryScreen._secondary,
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.item});

  final _HistoryItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 109,
      padding: const EdgeInsets.fromLTRB(19, 16, 16, 16),
      decoration: BoxDecoration(
        color: HistoryScreen._white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: HistoryScreen._shadow,
            offset: Offset(0, 4),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                item.name,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: HistoryScreen._black,
                ),
              ),
              const SizedBox(width: 18),
              Container(
                height: 16,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: HistoryScreen._greenSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  item.type,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: HistoryScreen._green,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                height: 21,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: HistoryScreen._greenSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '✅',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item.status,
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: HistoryScreen._green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.timestamp,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: HistoryScreen._secondary,
            ),
          ),
          const Spacer(),
          Container(
            height: 21,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: HistoryScreen._soft,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              item.plan,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: HistoryScreen._black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryItem {
  const _HistoryItem({
    this.name = 'Annapurna Mess',
    this.type = 'Veg',
    this.status = 'Success',
    this.timestamp = 'Fri, Mar 27 · 1:05 PM',
    this.plan = 'Day + Night',
  });

  final String name;
  final String type;
  final String status;
  final String timestamp;
  final String plan;
}

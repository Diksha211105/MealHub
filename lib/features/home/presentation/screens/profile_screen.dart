import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mealhub/features/home/presentation/widgets/home_bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _bg = Color(0xFFFBFAF9);
  static const _white = Color(0xFFFFFFFF);
  static const _black = Color(0xFF000000);
  static const _secondary = Color(0xFF7E6F67);
  static const _muted = Color(0xFF9E9E9E);
  static const _soft = Color(0xFFF3F0ED);
  static const _orange = Color(0xFFF66E14);
  static const _orangeDark = Color(0xFFE66B1A);
  static const _border = Color(0xFFE3DDD7);
  static const _shadow = Color(0x14000000);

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
                padding: const EdgeInsets.fromLTRB(17, 16, 17, 16),
                children: const [
                  _ProfileHeader(),
                  SizedBox(height: 18),
                  _ProfileCard(),
                  SizedBox(height: 18),
                  _DetailField(
                    label: 'Student Name',
                    value: 'Diksha Shelke',
                    icon: Icons.person_outline_rounded,
                  ),
                  SizedBox(height: 14),
                  _DetailField(
                    label: 'Phone Number',
                    value: '+91 98765 43210',
                    icon: Icons.phone_outlined,
                  ),
                  SizedBox(height: 14),
                  _DetailField(
                    label: 'Student Email',
                    value: 'student@college.edu',
                    icon: Icons.mail_outline_rounded,
                  ),
                  SizedBox(height: 14),
                  _DetailField(
                    label: 'Date of Birth',
                    value: '12-08-2003',
                    icon: Icons.calendar_month_outlined,
                  ),
                  SizedBox(height: 22),
                  _PrimaryAction(),
                  SizedBox(height: 28),
                ],
              ),
            ),
            const HomeBottomNav(currentTab: HomeNavTab.profile),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [ProfileScreen._orange, ProfileScreen._orangeDark],
              stops: [0.32, 0.87],
            ),
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(
                color: ProfileScreen._shadow,
                offset: Offset(0, 8),
                blurRadius: 16,
              ),
            ],
          ),
          child: const Icon(Icons.person_rounded, color: Colors.white, size: 24),
        ),
        const SizedBox(width: 14),
        Text(
          'Profile',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: ProfileScreen._black,
          ),
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
      decoration: BoxDecoration(
        color: ProfileScreen._white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: ProfileScreen._shadow,
            offset: Offset(0, 6),
            blurRadius: 18,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [ProfileScreen._orange, ProfileScreen._orangeDark],
                stops: [0.32, 0.87],
              ),
            ),
            child: const Icon(Icons.person_rounded, size: 44, color: Colors.white),
          ),
          const SizedBox(height: 14),
          Text(
            'Diksha Shelke',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: ProfileScreen._black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'MealFlex Student Account',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: ProfileScreen._secondary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(
                child: _StatTile(label: 'Plan', value: 'Day + Night'),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _StatTile(label: 'Status', value: 'Active'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: ProfileScreen._soft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: ProfileScreen._muted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: ProfileScreen._black,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailField extends StatelessWidget {
  const _DetailField({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: ProfileScreen._secondary,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: ProfileScreen._white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ProfileScreen._border),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: ProfileScreen._muted),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ProfileScreen._black,
                  ),
                ),
              ),
              const Icon(
                Icons.edit_outlined,
                size: 18,
                color: ProfileScreen._muted,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [ProfileScreen._orange, ProfileScreen._orangeDark],
          stops: [0.32, 0.87],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      alignment: Alignment.center,
      child: Text(
        'Update Profile',
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}

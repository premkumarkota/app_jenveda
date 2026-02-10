import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jenvedha_app/core/theme/app_theme.dart';
import '../../../home/domain/entities/home_entities.dart';

class ProfilePage extends StatefulWidget {
  final UserEntity user;

  const ProfilePage({super.key, required this.user});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Animation<double>> _listAnimations = [];

  // Theme colors
  static const Color _primaryStart = Color(0xFF6366F1);
  static const Color _accentPink = Color(0xFFEC4899);

  @override
  void initState() {
    super.initState();
    setDarkStatusBar();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    for (int i = 0; i < 8; i++) {
      double start = (0.1 + (i * 0.08)).clamp(0.0, 0.7);
      double end = (start + 0.3).clamp(0.0, 1.0);
      _listAnimations.add(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );
    }

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Header with avatar - all in one container
            _buildHeaderWithProfile(),

            // Menu Content
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAnimatedItem(
                    index: 0,
                    child: _buildProfileCard([
                      _buildMenuTile(
                        icon: Icons.person_outline_rounded,
                        title: 'My Profile',
                        iconBgColor: const Color(0xFFEEF2FF),
                        iconColor: const Color(0xFF6366F1),
                      ),
                      _buildDivider(),
                      _buildMenuTile(
                        icon: Icons.notifications_none_rounded,
                        title: 'Notifications',
                        iconBgColor: const Color(0xFFEFF6FF),
                        iconColor: const Color(0xFF3B82F6),
                      ),
                    ]),
                  ),

                  const SizedBox(height: 24),
                  _buildAnimatedItem(
                    index: 1,
                    child: _buildSectionTitle('SECURITY'),
                  ),
                  _buildAnimatedItem(
                    index: 2,
                    child: _buildProfileCard([
                      _buildMenuTile(
                        icon: Icons.fingerprint_rounded,
                        title: 'Biometric Lock',
                        iconBgColor: const Color(0xFFECFDF5),
                        iconColor: const Color(0xFF10B981),
                        trailing: Switch(
                          value: true,
                          onChanged: (v) {},
                          activeColor: const Color(0xFF7C3AED),
                        ),
                      ),
                      _buildDivider(),
                      _buildMenuTile(
                        icon: Icons.lock_outline_rounded,
                        title: 'Change Password',
                        iconBgColor: const Color(0xFFFFF7ED),
                        iconColor: const Color(0xFFF59E0B),
                      ),
                    ]),
                  ),

                  const SizedBox(height: 24),
                  _buildAnimatedItem(
                    index: 3,
                    child: _buildSectionTitle('SUPPORT'),
                  ),
                  _buildAnimatedItem(
                    index: 4,
                    child: _buildProfileCard([
                      _buildMenuTile(
                        icon: Icons.help_outline_rounded,
                        title: 'Help Center',
                        iconBgColor: const Color(0xFFF8FAFC),
                        iconColor: const Color(0xFF64748B),
                      ),
                      _buildDivider(),
                      _buildMenuTile(
                        icon: Icons.info_outline_rounded,
                        title: 'About App',
                        iconBgColor: const Color(0xFFF8FAFC),
                        iconColor: const Color(0xFF64748B),
                      ),
                    ]),
                  ),

                  const SizedBox(height: 24),
                  _buildAnimatedItem(index: 5, child: _buildLogoutButton()),

                  const SizedBox(height: 16),
                  Center(
                    child: Text(
                      'VERSION 2.4.0 • BUILD 302',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                        color: const Color(0xFFA1A1AA),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderWithProfile() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF3730A3)],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF312E81).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Column(
            children: [
              // Top bar with back button
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.15),
                            Colors.white.withValues(alpha: 0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Profile',
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Avatar with gradient ring
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_primaryStart, _accentPink],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _accentPink.withValues(alpha: 0.3),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF312E81),
                  ),
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white10,
                    backgroundImage: NetworkImage(widget.user.avatarUrl),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // User Name
              Text(
                widget.user.name,
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 4),

              // User Role
              Text(
                widget.user.role,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),

              const SizedBox(height: 14),

              // Employee ID Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0.15),
                      Colors.white.withValues(alpha: 0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.badge_outlined,
                      size: 16,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      widget.user.employeeId,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedItem({required int index, required Widget child}) {
    if (index >= _listAnimations.length) return child;
    final animation = _listAnimations[index];
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 40 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: const Color(0xFF64748B),
        ),
      ),
    );
  }

  Widget _buildProfileCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required Color iconBgColor,
    required Color iconColor,
    Widget? trailing,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1D2E),
                  ),
                ),
              ),
              trailing ??
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFFCBD5E1),
                    size: 24,
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: const Color(0xFFF1F5F9),
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFFE4E6), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEF4444).withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.of(context).popUntil((route) => route.isFirst),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.logout_rounded,
                    color: Color(0xFFEF4444),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Log Out',
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFEF4444),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

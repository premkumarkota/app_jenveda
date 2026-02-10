import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Animation<double>> _listAnimations = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Create 10 staggered animations with safe interval boundaries
    for (int i = 0; i < 10; i++) {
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
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildSliverHeader(context),
        ],
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          physics: const BouncingScrollPhysics(),
          children: [
            _buildAnimatedItem(
              index: 0,
              child: _buildSectionHeader('Today', badge: '3 NEW'),
            ),
            const SizedBox(height: 16),
            _buildAnimatedItem(
              index: 1,
              child: _buildNotificationCard(
                title: 'Check-in Successful',
                description:
                    'You have successfully checked in at 09:15 AM today.',
                time: 'Just now',
                icon: Icons.beenhere_rounded,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFF10B981).withValues(alpha: 0.05),
                isUnread: true,
              ),
            ),
            const SizedBox(height: 12),
            _buildAnimatedItem(
              index: 2,
              child: _buildNotificationCard(
                title: 'Leave Request Approved',
                description:
                    'Your annual leave for Oct 20-22 has been confirmed by your manager.',
                time: '2h ago',
                icon: Icons.calendar_today_rounded,
                iconColor: const Color(0xFF7C3AED),
                iconBg: const Color(0xFF7C3AED).withValues(alpha: 0.05),
                isUnread: true,
              ),
            ),
            const SizedBox(height: 12),
            _buildAnimatedItem(
              index: 3,
              child: _buildNotificationCard(
                title: 'September Payslip Ready',
                description:
                    'Your salary slip is now available for download. View your earnings and...',
                time: '5h ago',
                icon: Icons.account_balance_wallet_rounded,
                iconColor: const Color(0xFF0EA5E9),
                iconBg: const Color(0xFF0EA5E9).withValues(alpha: 0.05),
                isUnread: true,
              ),
            ),
            const SizedBox(height: 32),
            _buildAnimatedItem(
              index: 4,
              child: _buildSectionHeader('Yesterday', subTitle: 'Oct 18, 2023'),
            ),
            const SizedBox(height: 16),
            _buildAnimatedItem(
              index: 5,
              child: _buildNotificationCard(
                title: 'Missing Punch-out',
                description:
                    'You missed a punch-out record on Thursday, Oct 18th. Please regularize.',
                time: '1d ago',
                icon: Icons.priority_high_rounded,
                iconColor: const Color(0xFFEF4444),
                iconBg: const Color(0xFFEF4444).withValues(alpha: 0.05),
              ),
            ),
            const SizedBox(height: 12),
            _buildAnimatedItem(
              index: 6,
              child: _buildNotificationCard(
                title: 'New Travel Policy',
                description:
                    'The company has updated the corporate travel guidelines for 2024.',
                time: '1d ago',
                icon: Icons.description_rounded,
                iconColor: const Color(0xFF64748B),
                iconBg: const Color(0xFF64748B).withValues(alpha: 0.05),
              ),
            ),
            const SizedBox(height: 12),
            _buildAnimatedItem(
              index: 7,
              child: _buildNotificationCard(
                title: 'Townhall Meeting Invitation',
                description:
                    'Join us for the monthly quarterly performance review this Friday.',
                time: '1d ago',
                icon: Icons.groups_rounded,
                iconColor: const Color(0xFF6366F1),
                iconBg: const Color(0xFF6366F1).withValues(alpha: 0.05),
              ),
            ),
            const SizedBox(height: 32),
            _buildAnimatedItem(
              index: 8,
              child: _buildSectionHeader('Last Week'),
            ),
            const SizedBox(height: 16),
            _buildAnimatedItem(
              index: 9,
              child: _buildNotificationCard(
                title: 'Performance Review',
                description:
                    'Your Q3 performance review has been uploaded and shared with you.',
                time: '4d ago',
                icon: Icons.analytics_rounded,
                iconColor: const Color(0xFFF59E0B),
                iconBg: const Color(0xFFF59E0B).withValues(alpha: 0.05),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedItem({required int index, required Widget child}) {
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

  Widget _buildSliverHeader(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: false,
      elevation: 0,
      backgroundColor: const Color(0xFF673AB7),
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 16,
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Notifications',
        style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: -0.5,
        ),
      ),
      centerTitle: false,
    );
  }

  Widget _buildSectionHeader(String title, {String? badge, String? subTitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1D2E),
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF6366F1),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        if (subTitle != null)
          Text(
            subTitle,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey[400],
              fontStyle: FontStyle.italic,
            ),
          ),
      ],
    );
  }

  Widget _buildNotificationCard({
    required String title,
    required String description,
    required String time,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    bool isUnread = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1A1D2E),
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        description,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey[500],
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isUnread) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Color(0xFF3B82F6),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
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

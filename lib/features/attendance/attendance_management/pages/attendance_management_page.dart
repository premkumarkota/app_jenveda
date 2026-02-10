import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jenvedha_app/features/attendance/attendance_management/pages/apply_adjustment_page.dart';
import 'package:jenvedha_app/features/attendance/attendance_management/pages/adjustment_summary_page.dart';
import 'package:jenvedha_app/features/attendance/my_attendance/widgets/unified_app_bar.dart';
import 'package:jenvedha_app/core/theme/app_theme.dart';

class AttendanceManagementPage extends StatefulWidget {
  const AttendanceManagementPage({super.key});

  @override
  State<AttendanceManagementPage> createState() =>
      _AttendanceManagementPageState();
}

class _AttendanceManagementPageState extends State<AttendanceManagementPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  int _selectedStatIndex = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const UnifiedAppBar(title: 'Attendance Adjustment'),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    _buildMonthAndActions(),
                    const SizedBox(height: 20),
                    _buildStatsGrid(),
                    const SizedBox(height: 28),
                    _buildAdjustmentList(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildMonthAndActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'September 2023',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1A1D2E),
            ),
          ),
          Row(
            children: [
              _buildActionButton(Icons.file_download_outlined),
              const SizedBox(width: 12),
              _buildActionButton(Icons.filter_list_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: const Color(0xFF673AB7), size: 20),
    );
  }

  Widget _buildStatsGrid() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _buildStatCard(0, '11', 'All Leaves', const Color(0xFF673AB7)),
          _buildStatCard(1, '06', 'Submitted', const Color(0xFF757575)),
          _buildStatCard(2, '02', 'Approved', const Color(0xFF2E7D32)),
          _buildStatCard(3, '04', 'Rejected', const Color(0xFFC62828)),
        ],
      ),
    );
  }

  Widget _buildStatCard(int index, String count, String label, Color color) {
    bool isSelected = _selectedStatIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        width: 110,
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: (isSelected ? color : Colors.black).withValues(
                alpha: 0.08,
              ),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              count,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : const Color(0xFF1A1D2E),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.9)
                    : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdjustmentList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          _buildAdjustmentCard(
            date: '14-Sep-2023',
            type: 'Late-In Adjustment',
            status: 'Approved',
            statusColor: const Color(0xFF2E7D32),
            statusBg: const Color(0xFFE8F5E9),
          ),
          const SizedBox(height: 16),
          _buildAdjustmentCard(
            date: '14-Sep-2023',
            type: 'On Duty',
            status: 'Submitted',
            statusColor: const Color(0xFF757575),
            statusBg: const Color(0xFFF5F5F5),
            inTime: '09:00 AM',
            outTime: '06:00 PM',
          ),
          const SizedBox(height: 16),
          _buildAdjustmentCard(
            date: '13-Sep-2023',
            type: 'Time Adjustment',
            status: 'Recommended',
            statusColor: Colors.white,
            statusBg: const Color(0xFF512DA8),
            inTime: '09:10 AM',
            outTime: '06:10 PM',
          ),
          const SizedBox(height: 16),
          _buildAdjustmentCard(
            date: '12-Sep-2023',
            type: 'Time Adjustment',
            status: 'Approved',
            statusColor: const Color(0xFF2E7D32),
            statusBg: const Color(0xFFE8F5E9),
            inTime: '09:00 AM',
            outTime: '--',
          ),
        ],
      ),
    );
  }

  Widget _buildAdjustmentCard({
    required String date,
    required String type,
    required String status,
    required Color statusColor,
    required Color statusBg,
    String? inTime,
    String? outTime,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              AppPageTransition(page: const AdjustmentSummaryPage()),
            );
          },
          borderRadius: BorderRadius.circular(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          date,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[400],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: statusBg,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(
                            status,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      type,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1A1D2E),
                      ),
                    ),
                    const SizedBox(height: 16),
                    IntrinsicHeight(
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildInfoColumn(
                              Icons.location_on_rounded,
                              'Hyderabad, SR Nagar',
                              'General',
                            ),
                          ),
                          Container(
                            width: 1,
                            margin: const EdgeInsets.symmetric(horizontal: 12),
                            color: Colors.grey[100],
                          ),
                          Expanded(
                            child: _buildInfoColumn(
                              Icons.location_on_rounded,
                              'Hyderabad, SR Nagar',
                              'General',
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (inTime != null || outTime != null) ...[
                      const SizedBox(height: 16),
                      const Divider(height: 1),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          if (inTime != null)
                            Expanded(
                              child: _buildTimeDisplay(
                                'IN',
                                inTime,
                                Colors.green,
                              ),
                            ),
                          if (outTime != null)
                            Expanded(
                              child: _buildTimeDisplay(
                                'OUT',
                                outTime,
                                Colors.red,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(IconData icon, String primary, String secondary) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: const Color(0xFF673AB7)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                primary,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1D2E),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            secondary,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: Colors.grey[500],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeDisplay(String label, String time, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: color,
            letterSpacing: 1,
          ),
        ),
        Text(
          time,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1A1D2E),
          ),
        ),
      ],
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF673AB7), Color(0xFF512DA8)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF673AB7).withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            AppPageTransition(page: const ApplyAdjustmentPage()),
          );
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        icon: const Icon(Icons.add_rounded, color: Colors.white, size: 24),
        label: Text(
          'New Request',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

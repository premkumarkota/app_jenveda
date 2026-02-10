import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:jenvedha_app/core/theme/app_theme.dart';
import 'package:jenvedha_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:jenvedha_app/features/home/presentation/bloc/home_event.dart';
import 'package:jenvedha_app/features/home/presentation/bloc/home_state.dart';
import 'package:jenvedha_app/features/home/domain/entities/home_entities.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/profile_header.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/quick_access_grid.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/milestone_section.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/birthday_section.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/stacked_cards.dart';
import 'package:jenvedha_app/features/attendance/presentation/widgets/attendance_selection_sheet.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc()..add(LoadHomeData()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;
  Map<String, List<ActionEntity>> _loopedActionsMap = {};

  @override
  void initState() {
    super.initState();
    setLightStatusBar();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return _buildShimmerLoading();
            } else if (state is HomeLoaded) {
              return _buildContent(state);
            } else if (state is HomeError) {
              return Center(
                child: Text(state.message, style: AppTextStyles.bodyMedium),
              );
            }
            return const SizedBox();
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // ========== SHIMMER LOADING ==========
  Widget _buildShimmerLoading() {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: [
          _buildProfileHeaderShimmer(),
          const SizedBox(height: 24),
          _buildQuickAccessShimmer(),
          const SizedBox(height: 24),
          _buildActionCardsShimmer(),
          const SizedBox(height: 24),
          _buildSectionShimmer(),
          const SizedBox(height: 16),
          _buildListItemsShimmer(),
        ],
      ),
    );
  }

  Widget _buildShimmerBox({
    required double width,
    required double height,
    double borderRadius = 12,
  }) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFE2E8F0),
      highlightColor: const Color(0xFFF1F5F9),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }

  Widget _buildProfileHeaderShimmer() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7C3AED), Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          // Top bar shimmer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _shimmerCircle(44),
              _shimmerPill(100, 36),
              _shimmerCircle(44),
            ],
          ),
          const SizedBox(height: 20),

          // User card shimmer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                _shimmerCircle(60),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _shimmerPill(120, 16),
                      const SizedBox(height: 8),
                      _shimmerPill(80, 12),
                      const SizedBox(height: 8),
                      _shimmerPill(100, 20),
                    ],
                  ),
                ),
                _shimmerPill(90, 44),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Attendance card shimmer
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    _shimmerCircle(40),
                    const SizedBox(width: 12),
                    _shimmerPill(120, 16),
                    const Spacer(),
                    _shimmerPill(80, 32),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _shimmerCircle(84),
                    Column(
                      children: [
                        _shimmerPill(50, 40),
                        const SizedBox(height: 8),
                        _shimmerPill(40, 12),
                      ],
                    ),
                    Column(
                      children: [
                        _shimmerPill(50, 40),
                        const SizedBox(height: 8),
                        _shimmerPill(50, 12),
                      ],
                    ),
                    Column(
                      children: [
                        _shimmerPill(50, 40),
                        const SizedBox(height: 8),
                        _shimmerPill(45, 12),
                      ],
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

  Widget _shimmerCircle(double size) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.3),
      highlightColor: Colors.white.withValues(alpha: 0.5),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      ),
    );
  }

  Widget _shimmerPill(double width, double height) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.3),
      highlightColor: Colors.white.withValues(alpha: 0.5),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(height / 2),
        ),
      ),
    );
  }

  Widget _buildQuickAccessShimmer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildShimmerBox(width: 120, height: 24),
              _buildShimmerBox(width: 80, height: 36, borderRadius: 10),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              4,
              (index) => Column(
                children: [
                  _buildShimmerBox(width: 56, height: 56, borderRadius: 16),
                  const SizedBox(height: 10),
                  _buildShimmerBox(width: 60, height: 14),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCardsShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildShimmerBox(width: 140, height: 24),
              _buildShimmerBox(width: 70, height: 32, borderRadius: 10),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 180,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: _buildShimmerBox(
              width: double.infinity,
              height: 180,
              borderRadius: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildShimmerBox(width: 120, height: 20),
          _buildShimmerBox(width: 60, height: 28, borderRadius: 8),
        ],
      ),
    );
  }

  Widget _buildListItemsShimmer() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _buildShimmerBox(width: 48, height: 48, borderRadius: 12),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildShimmerBox(width: 140, height: 16),
                        const SizedBox(height: 8),
                        _buildShimmerBox(width: 100, height: 12),
                      ],
                    ),
                  ),
                  _buildShimmerBox(width: 60, height: 28, borderRadius: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ========== ACTUAL CONTENT ==========
  Widget _buildContent(HomeLoaded state) {
    if (_loopedActionsMap.isEmpty && state.actions.isNotEmpty) {
      for (final action in state.actions) {
        if (!_loopedActionsMap.containsKey(action.title)) {
          _loopedActionsMap[action.title] = [];
        }
        _loopedActionsMap[action.title]!.add(action);
      }
    }

    return SingleChildScrollView(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          ProfileHeader(user: state.user, attendance: state.attendance),
          const SizedBox(height: 24),
          const QuickAccessGrid(),
          const SizedBox(height: 16),
          ..._loopedActionsMap.entries.map((entry) {
            final String title = entry.key;
            final List<ActionEntity> items = entry.value;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1E293B),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF7C3AED,
                          ).withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'See All',
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF7C3AED),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: StackedActionCards(
                    actions: items.toList(),
                    onSwipe: (action, isApproved) {
                      setState(() {
                        final itemsList = _loopedActionsMap[title]!;
                        final swiped = itemsList.removeAt(0);
                        itemsList.add(swiped);
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${isApproved ? 'Approved' : 'Rejected'} ${action.personName}\'s ${action.title}',
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          backgroundColor: isApproved
                              ? const Color(0xFF10B981)
                              : const Color(0xFFEF4444),
                          duration: const Duration(milliseconds: 800),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 16),
          MilestoneSection(milestones: state.milestones),
          const SizedBox(height: 8),
          BirthdaySection(birthdays: state.birthdays),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // ========== BOTTOM NAV BAR ==========
  Widget _buildBottomNavBar() {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        height: 72,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF7C3AED).withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(0, Icons.grid_view_rounded, 'Home'),
            _buildNavItem(1, Icons.calendar_today_rounded, 'Leaves'),
            _buildNavItem(
              2,
              Icons.fingerprint_rounded,
              'Attend',
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (context) => const AttendanceSelectionSheet(),
                );
              },
            ),
            _buildNavItem(3, Icons.account_balance_wallet_rounded, 'Claims'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData icon,
    String label, {
    VoidCallback? onTap,
  }) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: onTap ?? () => setState(() => _selectedIndex = index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF7C3AED), Color(0xFF6366F1)],
                )
              : null,
          borderRadius: BorderRadius.circular(18),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF7C3AED).withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFF94A3B8),
              size: 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jenvedha_app/features/attendance/attendance_management/pages/adjustment_success_page.dart';
import 'package:jenvedha_app/features/attendance/my_attendance/widgets/unified_app_bar.dart';

class ApplyAdjustmentPage extends StatefulWidget {
  const ApplyAdjustmentPage({super.key});

  @override
  State<ApplyAdjustmentPage> createState() => _ApplyAdjustmentPageState();
}

class _ApplyAdjustmentPageState extends State<ApplyAdjustmentPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  String? _selectedAdjustmentType;
  String? _selectedProject;
  String? _selectedShift;
  String? _selectedLocation;

  final List<String> _adjustmentTypes = [
    'On Duty',
    'Time Adjustment',
    'Late-In Adjustment',
  ];
  final List<String> _projects = [
    'MSME - Pipeline',
    'Enterprise Project',
    'Mobile App Development',
  ];
  final List<String> _shifts = [
    'Morning Shift-1',
    'Morning Shift-2',
    'Afternoon Shift',
    'Night Shift',
  ];
  final List<String> _locations = [
    'Hyderabad, SR Nagar',
    'Bangalore, Koramangala',
    'Mumbai, Andheri',
  ];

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
          const UnifiedAppBar(title: 'Apply Attendance Adjustment'),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDropdownField(
                        'Adjustment Type',
                        _selectedAdjustmentType,
                        () => _showSelectionSheet(
                          'Adjustment Type',
                          _adjustmentTypes,
                          _selectedAdjustmentType,
                          (v) => setState(() => _selectedAdjustmentType = v),
                        ),
                        isRequired: true,
                      ),
                      const SizedBox(height: 20),
                      _buildDropdownField(
                        'Project Name',
                        _selectedProject,
                        () => _showSelectionSheet(
                          'Project Name',
                          _projects,
                          _selectedProject,
                          (v) => setState(() => _selectedProject = v),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildDropdownField(
                        'Shift Name',
                        _selectedShift,
                        () => _showSelectionSheet(
                          'Shift Name',
                          _shifts,
                          _selectedShift,
                          (v) => setState(() => _selectedShift = v),
                        ),
                        isRequired: true,
                      ),
                      const SizedBox(height: 24),

                      // Date Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildDateTimePicker(
                              'Check In Date',
                              'DD MMM YYYY',
                              'dddd',
                              isRequired: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Color(0xFF673AB7),
                            size: 20,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildDateTimePicker(
                              'Check Out Date',
                              'DD MMM YYYY',
                              'dddd',
                              isRequired: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Time Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildTimeInput(
                              'In Time',
                              '00:00 PM',
                              isRequired: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Color(0xFF673AB7),
                            size: 20,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTimeInput(
                              'Out Time',
                              '00:00 PM',
                              isRequired: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      _buildDropdownField(
                        'Location',
                        _selectedLocation,
                        () => _showSelectionSheet(
                          'Location',
                          _locations,
                          _selectedLocation,
                          (v) => setState(() => _selectedLocation = v),
                        ),
                        isRequired: true,
                      ),
                      const SizedBox(height: 24),

                      // File Upload
                      _buildLabel('Select File'),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'PNG/ JPG/ DOC/ DOCX/ PDF',
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[400],
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.attachment_rounded,
                              color: const Color(0xFF673AB7),
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '*Note: Supported Document Formats : PNG/ JPG/ DOC/ DOCX/ PDF (File Size : Max 20 MB)',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Colors.grey[500],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Remarks
                      _buildLabel('Remarks'),
                      const SizedBox(height: 8),
                      TextField(
                        maxLines: 2,
                        decoration: InputDecoration(
                          hintText: 'Write Remarks ....',
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey[400],
                            fontSize: 13,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(16),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey[200]!),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Color(0xFF673AB7),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Approvers
                      Text(
                        'Approvers',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF1A1D2E),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildApproverItem(
                              'Recommender',
                              'Rajini Gorantla',
                              'https://api.dicebear.com/7.x/avataaars/svg?seed=Rajini',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildApproverItem(
                              'Approver',
                              'Mahesh',
                              'https://api.dicebear.com/7.x/avataaars/svg?seed=Mahesh',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),

                      // Action Buttons
                      _buildActionButton(
                        'Submit',
                        const Color(0xFF673AB7),
                        Colors.white,
                        Icons.check_rounded,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const AdjustmentSuccessPage(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _buildActionButton(
                        'Cancel',
                        Colors.white,
                        const Color(0xFF673AB7),
                        Icons.close_rounded,
                        isOutlined: true,
                        onTap: () => Navigator.pop(context),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, {bool isRequired = false}) {
    return Row(
      children: [
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1D2E),
          ),
        ),
        if (isRequired)
          const Text(
            ' *',
            style: TextStyle(
              color: Color(0xFFFF416C),
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String? value,
    VoidCallback onTap, {
    bool isRequired = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, isRequired: isRequired),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value ?? 'Select Option',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: value == null
                        ? Colors.grey[400]
                        : const Color(0xFF1A1D2E),
                    fontWeight: value == null
                        ? FontWeight.w400
                        : FontWeight.w600,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateTimePicker(
    String label,
    String value,
    String subValue, {
    bool isRequired = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, isRequired: isRequired),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              value.substring(0, 2),
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1D2E),
              ),
            ),
            const SizedBox(width: 6),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value.substring(3),
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                    height: 1.1,
                  ),
                ),
                Text(
                  subValue,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[400],
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeInput(String label, String time, {bool isRequired = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, isRequired: isRequired),
        const SizedBox(height: 8),
        Text(
          time,
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1A1D2E),
          ),
        ),
      ],
    );
  }

  Widget _buildApproverItem(String role, String name, String avatarUrl) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF673AB7).withValues(alpha: 0.2),
            ),
          ),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey[100],
            backgroundImage: NetworkImage(avatarUrl),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                role,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[500],
                ),
              ),
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1D2E),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    Color bgColor,
    Color textColor,
    IconData icon, {
    bool isOutlined = false,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: isOutlined ? Colors.transparent : bgColor,
        borderRadius: BorderRadius.circular(16),
        border: isOutlined ? Border.all(color: bgColor, width: 2) : null,
        boxShadow: isOutlined
            ? null
            : [
                BoxShadow(
                  color: bgColor.withValues(alpha: 0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: textColor, size: 20),
              const SizedBox(width: 10),
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSelectionSheet(
    String title,
    List<String> items,
    String? selectedItem,
    Function(String) onSelect,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1A1D2E),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              constraints: const BoxConstraints(maxHeight: 400),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  final isSelected = item == selectedItem;
                  return InkWell(
                    onTap: () {
                      onSelect(item);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF673AB7).withValues(alpha: 0.08)
                            : Colors.transparent,
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.grey[100]!,
                            width: 1,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          if (isSelected)
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Color(0xFF673AB7),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 14,
                              ),
                            )
                          else
                            Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.grey[300]!,
                                  width: 2,
                                ),
                              ),
                            ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              item,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: isSelected
                                    ? const Color(0xFF673AB7)
                                    : const Color(0xFF1A1D2E),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

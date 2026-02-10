import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SwipableCardWrapper extends StatefulWidget {
  final Widget child;
  final VoidCallback onSwipedRight;
  final VoidCallback onSwipedLeft;

  const SwipableCardWrapper({
    super.key,
    required this.child,
    required this.onSwipedRight,
    required this.onSwipedLeft,
  });

  @override
  State<SwipableCardWrapper> createState() => _SwipableCardWrapperState();
}

class _SwipableCardWrapperState extends State<SwipableCardWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset _offset = Offset.zero;
  double _rotation = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _offset += details.delta;
      _rotation = _offset.dx / 400;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_offset.dx > 150) {
      _swipeRight();
    } else if (_offset.dx < -150) {
      _swipeLeft();
    } else {
      _resetPosition();
    }
  }

  void _swipeRight() {
    _controller.forward().then((_) {
      widget.onSwipedRight();
    });
  }

  void _swipeLeft() {
    _controller.forward().then((_) {
      widget.onSwipedLeft();
    });
  }

  void _resetPosition() {
    setState(() {
      _offset = Offset.zero;
      _rotation = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rejectOpacity = (_offset.dx < 0)
        ? (_offset.dx.abs() / 150).clamp(0.0, 1.0)
        : 0.0;
    final approveOpacity = (_offset.dx > 0)
        ? (_offset.dx / 150).clamp(0.0, 1.0)
        : 0.0;

    return GestureDetector(
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The Card itself
          Transform.translate(
            offset: _offset,
            child: Transform.rotate(angle: _rotation, child: widget.child),
          ),

          // REJECT Label - Top Left (appears when swiping left)
          if (_offset.dx < 0)
            Positioned(
              top: 16,
              left: 36,
              child: Opacity(
                opacity: rejectOpacity,
                child: Transform.scale(
                  scale: 0.8 + (rejectOpacity * 0.4),
                  child: Transform.rotate(
                    angle: -0.2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFFEF4444,
                            ).withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        'REJECT',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // APPROVE Label - Top Right (appears when swiping right)
          if (_offset.dx > 0)
            Positioned(
              top: 16,
              right: 36,
              child: Opacity(
                opacity: approveOpacity,
                child: Transform.scale(
                  scale: 0.8 + (approveOpacity * 0.4),
                  child: Transform.rotate(
                    angle: 0.2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF10B981,
                            ).withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        'APPROVE',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

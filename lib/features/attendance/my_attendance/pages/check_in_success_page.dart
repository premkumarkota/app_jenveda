import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:jenvedha_app/core/theme/app_theme.dart';

class CheckInSuccessPage extends StatefulWidget {
  const CheckInSuccessPage({super.key});

  @override
  State<CheckInSuccessPage> createState() => _CheckInSuccessPageState();
}

class _CheckInSuccessPageState extends State<CheckInSuccessPage>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _rippleController;
  late AnimationController _particleController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  final List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    _slideAnimation = Tween<double>(begin: 40.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOutBack),
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );

    _mainController.forward();

    // Initialize particles
    for (int i = 0; i < 30; i++) {
      _particles.add(Particle());
    }
  }

  @override
  void dispose() {
    _mainController.dispose();
    _rippleController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Floating particles background
              AnimatedBuilder(
                animation: _particleController,
                builder: (context, child) {
                  return CustomPaint(
                    painter: ParticlePainter(_particles, isDark: false),
                    size: Size.infinite,
                  );
                },
              ),

              // Ripple effects around the icon
              AnimatedBuilder(
                animation: _rippleController,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      _buildRipple(1.2, _rippleController.value),
                      _buildRipple(0.8, (_rippleController.value + 0.5) % 1.0),
                    ],
                  );
                },
              ),

              // Main Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Success Icon with Elastic Scale Animation
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryPurple.withValues(
                            alpha: 0.05,
                          ),
                          border: Border.all(
                            color: AppColors.primaryPurple.withValues(
                              alpha: 0.1,
                            ),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.primaryGradient,
                              boxShadow: AppShadows.coloredGlow(
                                AppColors.primaryPurple,
                              ),
                            ),
                            child: const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 56,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),

                    // Animated Text Content
                    AnimatedBuilder(
                      animation: _mainController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _fadeAnimation.value,
                          child: Transform.translate(
                            offset: Offset(0, _slideAnimation.value),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Text(
                            'Check-in Successful!',
                            style: AppTextStyles.heading1.copyWith(
                              color: AppColors.textPrimary,
                              fontSize: 32,
                              letterSpacing: -0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Your attendance has been recorded.\nHave a productive day ahead!',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 80),

                    // Success Details Card
                    AnimatedBuilder(
                      animation: _mainController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _fadeAnimation.value,
                          child: Transform.translate(
                            offset: Offset(0, _slideAnimation.value * 1.5),
                            child: child,
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.neutral100.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(AppRadius.xxl),
                          border: Border.all(color: AppColors.neutral200),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildMiniDetail(
                              Icons.access_time_rounded,
                              '09:00 AM',
                              'Check-in',
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppColors.neutral300,
                            ),
                            _buildMiniDetail(
                              Icons.location_on_rounded,
                              'Office HQ',
                              'Location',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Action Button
                    AnimatedBuilder(
                      animation: _mainController,
                      builder: (context, child) {
                        return Opacity(
                          opacity: _fadeAnimation.value,
                          child: Transform.translate(
                            offset: Offset(0, _slideAnimation.value * 2),
                            child: child,
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.large),
                          gradient: AppColors.primaryGradient,
                          boxShadow: AppShadows.coloredGlow(
                            AppColors.primaryPurple,
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              // Pop success screen to get back to MyAttendancePage
                              Navigator.of(context).pop();
                            },
                            borderRadius: BorderRadius.circular(
                              AppRadius.large,
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.arrow_back_rounded,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Go back',
                                    style: AppTextStyles.button.copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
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

  Widget _buildMiniDetail(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryViolet, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTextStyles.labelLarge.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildRipple(double sizeFactor, double progress) {
    return Container(
      width: 450 * sizeFactor * progress,
      height: 450 * sizeFactor * progress,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.primaryPurple.withValues(
            alpha: (1.0 - progress) * 0.1,
          ),
          width: 1.5,
        ),
      ),
    );
  }
}

class Particle {
  late double x, y;
  late double size;
  late double speed;
  late double angle;
  late Color color;
  late double opacity;

  Particle() {
    reset();
  }

  void reset() {
    final random = math.Random();
    x = random.nextDouble() * 400 - 200;
    y = random.nextDouble() * 800 - 400;
    size = 2.0 + random.nextDouble() * 4.0;
    speed = 0.2 + random.nextDouble() * 0.8;
    angle = random.nextDouble() * 2 * math.pi;
    opacity = 0.1 + random.nextDouble() * 0.4;

    final colors = [
      AppColors.primaryPurple,
      AppColors.primaryViolet,
      AppColors.primaryPink,
      Colors.white,
    ];
    color = colors[random.nextInt(colors.length)];
  }

  void update() {
    x += math.cos(angle) * speed;
    y += math.sin(angle) * speed;

    // Boundary check
    if (x.abs() > 300 || y.abs() > 500) {
      reset();
    }
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final bool isDark;

  ParticlePainter(this.particles, {this.isDark = true});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    canvas.translate(center.dx, center.dy);

    final paint = Paint()..style = PaintingStyle.fill;

    for (var particle in particles) {
      particle.update();
      double opacity = isDark ? particle.opacity : particle.opacity * 0.5;
      paint.color = particle.color.withValues(alpha: opacity);
      canvas.drawCircle(Offset(particle.x, particle.y), particle.size, paint);

      // Add a subtle glow to some particles
      if (particle.size > 4) {
        paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
        canvas.drawCircle(
          Offset(particle.x, particle.y),
          particle.size * 1.5,
          paint,
        );
        paint.maskFilter = null;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

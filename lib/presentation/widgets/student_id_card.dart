import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:student_app/core/utils/avatar_utils.dart';

class StudentIdCard extends StatefulWidget {
  final Map<String, String> selectedStudent;

  const StudentIdCard({
    super.key,
    required this.selectedStudent,
  });

  @override
  State<StudentIdCard> createState() => _StudentIdCardState();
}

class _StudentIdCardState extends State<StudentIdCard>
    with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;
  late AnimationController _entranceController;
  late Animation<double> _entranceAnimation;
  late AnimationController _qrCodeController;
  late Animation<double> _qrCodeAnimation;
  ui.Image? _qrImage;

  bool _isFlipped = false;

  @override
  void initState() {
    super.initState();

    // Flip animation controller
    _flipController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _flipController,
      curve: Curves.easeInOut,
    ));

    // Entrance animation controller
    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _entranceAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: const ElasticOutCurve(0.8),
    );

    // QR code animation controller
    _qrCodeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _qrCodeAnimation =
        CurvedAnimation(parent: _qrCodeController, curve: Curves.easeIn);

    // Start the entrance animation
    _entranceController.forward();

    // Chain the QR code animation to the flip animation
    _flipController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _qrCodeController.forward();
      } else if (status == AnimationStatus.dismissed) {
        _qrCodeController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _flipController.dispose();
    _entranceController.dispose();
    _qrCodeController.dispose();
    super.dispose();
  }

  Future<void> _generateQrImage() async {
    if (_qrImage != null) return;
    try {
      final painter = QrPainter(
        data: widget.selectedStudent['id'] ?? 'student_id',
        version: QrVersions.auto,
        gapless: true,
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: Colors.black,
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: Colors.black,
        ),
        errorCorrectionLevel: QrErrorCorrectLevel.H,
      );
      final imageData = await painter.toImageData(200);
      if (imageData == null) return;
      final codec =
          await ui.instantiateImageCodec(imageData.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      setState(() {
        _qrImage = frame.image;
      });
    } catch (e) {
      // Handle error
    }
  }

  void _handleTap() {
    if (_flipController.isAnimating) return;
    if (_isFlipped) {
      _flipController.reverse();
    } else {
      _generateQrImage();
      _flipController.forward();
    }
    setState(() {
      _isFlipped = !_isFlipped;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Transform.translate(
      offset: const Offset(0, -20), // Move the entire card up by 20 pixels
      child: AnimatedBuilder(
        animation: _entranceAnimation,
        builder: (context, child) {
          final yOffset = (1 - _entranceAnimation.value) * 150;
          return Transform.translate(
            offset: Offset(0, -yOffset),
            child: Opacity(
              opacity: _entranceAnimation.value.clamp(0.0, 1.0),
              child: child,
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 0), // Remove top margin
          child: Column(
            children: [
              // Lanyard
              _buildLanyard(isDark),

              // ID Card with flip animation
              GestureDetector(
                onTap: _handleTap,
                child: _buildIdCard(theme, isDark),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanyard(bool isDark) {
    return CustomPaint(
      size: const Size(40, 40),
      painter: LanyardPainter(isDark: isDark),
    );
  }

  Widget _buildIdCard(ThemeData theme, bool isDark) {
    return AnimatedBuilder(
      animation: _flipAnimation,
      builder: (context, child) {
        final angle = _flipAnimation.value *
            3.14159; // value from 0 to 1 -> angle from 0 to pi
        final isFront = _flipAnimation.value < 0.5;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001) // perspective
            ..rotateY(angle),
          child: isFront
              ? _buildFrontCard(theme, isDark)
              : Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..rotateY(3.14159), // Flip the back card
                  child: _buildBackCard(theme, isDark),
                ),
        );
      },
    );
  }

  Widget _buildFrontCard(ThemeData theme, bool isDark) {
    return Container(
      width: double.infinity,
      height: 205,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF0F172A), // Slate 900
                  const Color(0xFF1E293B), // Slate 800
                  const Color(0xFF0C1E3A), // Deep blue-slate
                ]
              : [
                  Colors.white,
                  Colors.grey.shade50,
                  Colors.blue.shade50,
                ],
          stops: const [0.0, 0.5, 1.0],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? const Color(0xFF3B82F6).withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.8),
          width: isDark ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: isDark ? 8 : 12,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // New decorative border
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      Colors.blue.withValues(alpha: 0.2),
                      Colors.transparent,
                      Colors.transparent,
                      Colors.blue.withValues(alpha: 0.2),
                    ],
                    stops: const [0.0, 0.2, 0.8, 1.0],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),

            // Background pattern
            Positioned.fill(
              child: CustomPaint(
                painter: IdCardPatternPainter(isDark: isDark),
              ),
            ),

            // Main content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with school logo and name
                  Row(
                    children: [
                      // School logo
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/school_logo.png',
                            width: 36,
                            height: 36,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                colors: isDark
                                    ? [
                                        const Color(0xFFD6EB0C),
                                        const Color(0xFF90D40D),
                                      ]
                                    : [
                                        const Color(0xFFC7D53F),
                                        const Color(0xFF97C344),
                                      ],
                              ).createShader(bounds),
                              child: const Text(
                                'St. Theresa\'s College',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                            Text(
                              'Student ID Card',
                              style: TextStyle(
                                fontSize: 11,
                                color: isDark
                                    ? const Color(0xFF94A3B8) // Slate 400
                                    : Colors.grey.shade600,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Student info section
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Student photo
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color:
                              isDark ? const Color(0xFF1E293B) : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark
                                ? const Color(0xFF60A5FA)
                                : const Color(0xFF3B82F6),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withValues(alpha: isDark ? 0.4 : 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                            if (isDark)
                              BoxShadow(
                                color: const Color(0xFF3B82F6)
                                    .withValues(alpha: 0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 0),
                              ),
                          ],
                        ),
                        child: ClipOval(
                          child: AvatarUtils.buildGenderAvatarWithImageAsset(
                            studentName: widget.selectedStudent['name']!,
                            radius: 32,
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      // Student details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Student name
                            Text(
                              widget.selectedStudent['name']!,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? const Color(0xFFF1F5F9) // Slate 100
                                    : const Color(0xFF1F2937),
                                height: 1.1,
                                letterSpacing: 0.2,
                              ),
                            ),

                            const SizedBox(height: 4),

                            // Class badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF3B82F6),
                                    Color(0xFF1D4ED8),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF3B82F6)
                                        .withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                'Class ${widget.selectedStudent['class']!}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(height: 6),

                            // Student ID
                            Row(
                              children: [
                                Text(
                                  'ID: ',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark
                                        ? const Color(0xFF94A3B8) // Slate 400
                                        : Colors.grey.shade600,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  widget.selectedStudent['id'] ?? 'STU001',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark
                                        ? const Color(0xFF60A5FA) // Blue 400
                                        : const Color(0xFF3B82F6),
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'monospace',
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Bottom section with powered by info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Powered by info
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Powered by',
                            style: TextStyle(
                              fontSize: 10,
                              color: isDark
                                  ? const Color(0xFF94A3B8) // Slate 400
                                  : Colors.grey.shade600,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Container(
                            width: 95,
                            height: 20,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.asset(
                                'assets/images/DiGiSchool_logo.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // New method for the back of the ID card
  Widget _buildBackCard(ThemeData theme, bool isDark) {
    return Container(
      width: double.infinity,
      height: 205,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF0F172A), // Slate 900
                  const Color(0xFF1E293B), // Slate 800
                  const Color(0xFF0C1E3A), // Deep blue-slate
                ]
              : [
                  Colors.white,
                  Colors.grey.shade50,
                  Colors.blue.shade50,
                ],
          stops: const [0.0, 0.5, 1.0],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? const Color(0xFF3B82F6).withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.8),
          width: isDark ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: isDark ? 8 : 12,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Background pattern
            Positioned.fill(
              child: CustomPaint(
                painter: IdCardPatternPainter(isDark: isDark),
              ),
            ),

            // QR Code content
            Center(
              child: AnimatedBuilder(
                animation: _qrCodeAnimation,
                builder: (context, child) {
                  if (_qrImage == null) {
                    return const CircularProgressIndicator();
                  }
                  return ClipRect(
                    child: Align(
                      alignment: Alignment.center,
                      heightFactor: _qrCodeAnimation.value,
                      widthFactor: _qrCodeAnimation.value,
                      child: RawImage(
                        image: _qrImage,
                        width: 150,
                        height: 150,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LanyardPainter extends CustomPainter {
  final bool isDark;

  LanyardPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.width / 2;

    // Lanyard strap
    final strapPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          isDark ? const Color(0xFF4A90E2) : const Color(0xFF3B82F6),
          isDark ? const Color(0xFF2C6ECB) : const Color(0xFF1D4ED8),
        ],
      ).createShader(Rect.fromLTWH(center - 2, 0, 4, size.height * 0.6))
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(center - 2, 0, 4, size.height * 0.6),
        const Radius.circular(2),
      ),
      strapPaint,
    );

    // Lanyard clip
    final clipPaint = Paint()
      ..color = isDark ? Colors.grey.shade600 : Colors.grey.shade400;

    final clipPath = Path()
      ..moveTo(center - 8, size.height * 0.5)
      ..lineTo(center + 8, size.height * 0.5)
      ..lineTo(center + 6, size.height * 0.8)
      ..lineTo(center - 6, size.height * 0.8)
      ..close();

    canvas.drawPath(clipPath, clipPaint);

    // Clip highlight
    final clipHighlightPaint = Paint()
      ..color = isDark ? Colors.grey.shade500 : Colors.grey.shade300;
    canvas.drawLine(
      Offset(center - 7, size.height * 0.5 + 2),
      Offset(center + 7, size.height * 0.5 + 2),
      clipHighlightPaint..strokeWidth = 1,
    );

    // Card holder slot
    final slotPaint = Paint()
      ..color = isDark ? Colors.grey.shade800 : Colors.grey.shade300;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
            center: Offset(center, size.height * 0.9), width: 20, height: 6),
        const Radius.circular(2),
      ),
      slotPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom painter for ID card background pattern
class IdCardPatternPainter extends CustomPainter {
  final bool isDark;

  IdCardPatternPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    // Create a subtle pattern without visible layers

    // Subtle grid pattern
    final gridPaint = Paint()
      ..color = Colors.blue.withValues(alpha: isDark ? 0.04 : 0.02)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.3;

    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

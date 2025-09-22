import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final bool isLoading;
  final Duration animationDuration;

  const AnimatedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.isLoading = false,
    this.animationDuration = const Duration(milliseconds: 200),
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final buttonWidget = GestureDetector(
      onTapDown: widget.onPressed != null
          ? (_) => setState(() => _isPressed = true)
          : null,
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: widget.animationDuration,
        curve: Curves.easeInOut,
        transform: Matrix4.identity()
          ..scaleByDouble(
              _isPressed ? 0.95 : 1.0, _isPressed ? 0.95 : 1.0, 1.0, 1.0),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            gradient: widget.onPressed != null
                ? LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.secondary,
                    ],
                  )
                : null,
            color: widget.onPressed == null
                ? Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.12)
                : null,
            borderRadius: BorderRadius.circular(16),
            boxShadow: widget.onPressed != null && !_isPressed
                ? [
                    BoxShadow(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.isLoading ? null : widget.onPressed,
              borderRadius: BorderRadius.circular(16),
              child: Center(
                child: widget.isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : DefaultTextStyle(
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              color: widget.onPressed != null
                                  ? Colors.white
                                  : Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.38),
                              fontWeight: FontWeight.w600,
                            ),
                        child: widget.child,
                      ),
              ),
            ),
          ),
        ),
      ),
    );

    // Apply additional animations based on button state
    if (widget.onPressed == null) {
      // Disabled state - no animations
      return buttonWidget;
    } else if (widget.isLoading) {
      // Loading state - subtle pulse animation
      return buttonWidget
          .animate(onPlay: (controller) => controller.repeat())
          .shimmer(duration: 1200.ms, color: Colors.white24)
          .scale(
              duration: 700.ms,
              curve: Curves.easeInOut,
              begin: const Offset(0.98, 0.98),
              end: const Offset(1.0, 1.0),
              alignment: Alignment.center);
    } else if (_isPressed) {
      // Pressed state - quick flash effect
      return buttonWidget
          .animate()
          .shimmer(duration: 400.ms, color: Colors.white30);
    } else {
      // Default state - subtle hover effect
      return buttonWidget
          .animate(onPlay: (controller) => controller.repeat())
          .scale(
              duration: 2000.ms,
              curve: Curves.easeInOut,
              begin: const Offset(0.995, 0.995),
              end: const Offset(1.005, 1.005),
              alignment: Alignment.center);
    }
  }
}

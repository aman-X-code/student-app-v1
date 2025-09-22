import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
// video_player kept if needed later, but not used with loader gate
// import 'package:video_player/video_player.dart';

/// Creates a smooth, interactive-feeling route transition combining
/// a subtle zoom, fade-in, and short vertical slide.
PageRouteBuilder<T> zoomFadeRoute<T>(
  Widget page, {
  Duration duration = const Duration(milliseconds: 360),
  Curve curve = Curves.easeOutCubic,
}) {
  return PageRouteBuilder<T>(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionDuration: duration,
    reverseTransitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: curve);
      final fade = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
      final scale = Tween<double>(begin: 0.98, end: 1.0).animate(curved);
      final slide =
          Tween<Offset>(begin: const Offset(0, 0.02), end: Offset.zero)
              .animate(curved);

      return FadeTransition(
        opacity: fade,
        child: SlideTransition(
          position: slide,
          child: ScaleTransition(
            scale: scale,
            child: child,
          ),
        ),
      );
    },
  );
}

/// A full-screen video gate transition that plays a short segment of a video
/// before showing the destination screen. Intended for opening key sections.
///
/// - Plays from [startMs] for [durationMs] then reveals [page].
/// - Back navigation is immediate (no video).
/*
class VideoGateRoute<T> extends PageRoute<T> {
  final Widget page;
  final String assetPath;
  final int startMs;
  final int durationMs;

  VideoGateRoute({
    required this.page,
    required this.assetPath,
    this.startMs = 0,
    this.durationMs = 2200,
  });

  @override
  Color? get barrierColor => Colors.black;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => Duration(milliseconds: durationMs);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) {
    return _VideoGate(
      page: page,
      assetPath: assetPath,
      startMs: startMs,
      durationMs: durationMs,
    );
  }

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    return child; // The widget handles its own animation
  }
}
*/

/*
class _VideoGate extends StatefulWidget {
  final Widget page;
  final String assetPath;
  final int startMs;
  final int durationMs;

  const _VideoGate({
    required this.page,
    required this.assetPath,
    required this.startMs,
    required this.durationMs,
  });

  @override
  State<_VideoGate> createState() => _VideoGateState();
}

class _VideoGateState extends State<_VideoGate> {
  late final VideoPlayerController _controller;
  bool _showPage = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) async {
        // Calculate a faster playback to fit desired duration
        final totalMs = _controller.value.duration.inMilliseconds;
        final segmentMs = (5000).clamp(0, totalMs); // use first ~5s max
        final playbackSpeed = segmentMs / widget.durationMs;
        _controller.setPlaybackSpeed(playbackSpeed.clamp(1.0, 3.0));
        await _controller.seekTo(Duration(milliseconds: widget.startMs));
        _controller.play();

        await Future.delayed(Duration(milliseconds: widget.durationMs));
        if (!mounted) return;
        setState(() => _showPage = true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _showPage
          ? widget.page
          : Container(
              color: Colors.black,
              alignment: Alignment.center,
              child: _controller.value.isInitialized
                  ? FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _controller.value.size.width,
                        height: _controller.value.size.height,
                        child: VideoPlayer(_controller),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
    );
  }
}
*/

/// A GIF-based gate that overlays a GIF for [revealAtMs] then reveals [page].
/// Back navigation is instant.
typedef SkeletonBuilder = Widget Function(BuildContext);

class GifGateRoute<T> extends PageRoute<T> {
  final Widget page;
  final int revealAtMs;
  final SkeletonBuilder? skeletonBuilder;

  GifGateRoute({
    required this.page,
    this.revealAtMs = 2500,
    this.skeletonBuilder,
  });

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 1);

  @override
  Duration get reverseTransitionDuration => Duration.zero; // instant back

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) {
    return _GifGate(
      page: page,
      revealAtMs: revealAtMs,
      skeletonBuilder: skeletonBuilder,
    );
  }

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    return child;
  }
}

class _GifGate extends StatefulWidget {
  final Widget page;
  final int revealAtMs;
  final SkeletonBuilder? skeletonBuilder;

  const _GifGate({
    required this.page,
    required this.revealAtMs,
    this.skeletonBuilder,
  });

  @override
  State<_GifGate> createState() => _GifGateState();
}

class _GifGateState extends State<_GifGate> {
  bool _showPage = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    // Just delay and reveal; loader paints immediately
    Future.delayed(Duration(milliseconds: widget.revealAtMs)).then((_) {
      if (!mounted) return;
      setState(() => _showPage = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _showPage
          ? widget.page
          : (widget.skeletonBuilder != null
              ? widget.skeletonBuilder!(context)
              : const _DefaultSkeleton()),
    );
  }
}

class _DefaultSkeleton extends StatelessWidget {
  const _DefaultSkeleton();

  @override
  Widget build(BuildContext context) {
    final base = Colors.grey.shade300;
    final highlight = Colors.grey.shade100;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Shimmer.fromColors(
          baseColor: base,
          highlightColor: highlight,
          period: const Duration(milliseconds: 1200),
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            itemBuilder: (context, index) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar placeholder
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: base,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Text and media block
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 12, width: double.infinity, color: base),
                        const SizedBox(height: 8),
                        FractionallySizedBox(
                          widthFactor: 0.6,
                          child: Container(height: 12, color: base),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 120,
                          decoration: BoxDecoration(
                            color: base,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 18),
            itemCount: 6,
          ),
        ),
      ),
    );
  }
}

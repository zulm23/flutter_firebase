import 'package:alert_info/alert_info.dart';
import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'package:iconsax/iconsax.dart';

enum StatusAlertInfo { success, warning, info, error }

class TAlertInfo {
  static void show(
    BuildContext context,
    String text,
    StatusAlertInfo status,
  ) {
    AlertInfo.show(
      context: context,
      text: text,
      typeInfo: typeInfo(status),
      position: MessagePosition.top,

      // duration:
      icon: Iconsax.check,
    );
  }

  static TypeInfo typeInfo(StatusAlertInfo status) {
    switch (status) {
      case StatusAlertInfo.success:
        return TypeInfo.success;
      case StatusAlertInfo.warning:
        return TypeInfo.warning;
      case StatusAlertInfo.info:
        return TypeInfo.info;
      default:
        return TypeInfo.error;
    }
  }
}

class AnimatedSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.lightBlue,
    Duration duration = const Duration(seconds: 2),
    bool positionBottom = false,
  }) {
    final overlay = Overlay.of(context);

    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) {
        return _AnimatedSnackBarWidget(
          message: message,
          backgroundColor: backgroundColor,
          duration: duration,
          positionBottom: positionBottom,

          onDismissed: () {
            overlayEntry.remove();
          },
        );
      },
    );

    overlay.insert(overlayEntry);
  }
}

class _AnimatedSnackBarWidget extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final Duration duration;
  final VoidCallback onDismissed;
  final bool positionBottom;

  const _AnimatedSnackBarWidget({
    required this.message,
    required this.backgroundColor,
    required this.duration,
    required this.onDismissed,
    required this.positionBottom,
  });

  @override
  State<_AnimatedSnackBarWidget> createState() =>
      _AnimatedSnackBarWidgetState();
}

class _AnimatedSnackBarWidgetState extends State<_AnimatedSnackBarWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _controller.forward();

    Future.delayed(widget.duration, () async {
      await _controller.reverse();

      widget.onDismissed();
    });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      //  widget.positionBottom == true ? bottom: 30:top: 20,
      bottom: widget.positionBottom ? 30 : null,
      top: !widget.positionBottom ? 30 : null,
      left: 20,
      right: 20,
      // top: 30,
      child: Material(
        color: Colors.transparent,
        child: FadeScaleTransition(
          animation: _controller,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: widget.backgroundColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              widget.message,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}

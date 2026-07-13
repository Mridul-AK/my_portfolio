import 'package:flutter/material.dart';

/// Rebuilds its child with the current hover state (used for web hover effects).
class Hoverable extends StatefulWidget {
  final Widget Function(bool hovering) builder;
  const Hoverable({super.key, required this.builder});
  @override
  State<Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<Hoverable> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: widget.builder(_h),
    );
  }
}

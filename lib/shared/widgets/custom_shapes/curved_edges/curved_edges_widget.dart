import 'package:flutter/material.dart';
import 'package:flutter_store/shared/widgets/custom_shapes/curved_edges/curved_edge.dart';

class CurveEdgeWidget extends StatelessWidget {
  const CurveEdgeWidget({super.key, required this.child});

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: CustomCurvedEdges(), child: child);
  }
}

import 'package:flutter/material.dart';

/// Rows of equally wide cards; cards in one row are stretched to the same height.
class EqualGrid extends StatelessWidget {
  const EqualGrid({super.key, required this.columns, required this.children, this.gap = 16});
  final int columns;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var row = 0; row < children.length; row += columns) ...[
          if (row > 0) SizedBox(height: gap),
          if (columns == 1)
            children[row]
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = row; i < row + columns; i++) ...[
                    if (i > row) SizedBox(width: gap),
                    Expanded(child: i < children.length ? children[i] : const SizedBox.shrink()),
                  ],
                ],
              ),
            ),
        ],
      ],
    );
  }
}

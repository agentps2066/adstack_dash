import 'package:flutter/material.dart';

class SecondaryTile extends StatelessWidget {
  const SecondaryTile({
    super.key,
    required this.rowHeight,
    required this.content,
  });

  final double rowHeight;
  final Widget content;

  @override
  Widget build(BuildContext context) {
    double rowHeight = 380.0;
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: double.infinity,
        height: rowHeight,
        color: const Color.fromARGB(255, 24, 0, 82),
        padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 24.0),
        child: content,
      ),
    );
  }
}

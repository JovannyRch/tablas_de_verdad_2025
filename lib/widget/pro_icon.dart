import 'package:flutter/material.dart';

class ProIconButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ProIconButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Badge(
        label: const Text('PRO'),
        child: IconButton.outlined(
          tooltip: 'PRO',
          onPressed: onPressed,
          icon: const Icon(Icons.diamond_outlined),
        ),
      ),
    );
  }
}

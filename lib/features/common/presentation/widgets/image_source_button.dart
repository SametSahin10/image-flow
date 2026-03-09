import 'package:flutter/material.dart';

class ImageSourceButton extends StatelessWidget {
  final Icon icon;
  final String label;
  final VoidCallback onPressed;

  const ImageSourceButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(elevation: 0),
        icon: icon,
        onPressed: onPressed,
        label: Text(label),
      ),
    );
  }
}

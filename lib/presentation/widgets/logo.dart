import 'package:flutter/material.dart';
import 'package:flutter_movie_app/common/extensions/size_extensions.dart';

class Logo extends StatelessWidget {
  final double height;

  const Logo({required this.height})
      : assert(height > 0, 'height should be greater than 0');

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/pngs/logo.png',
      color: Colors.white,
      height: height.h,
    );
  }
}

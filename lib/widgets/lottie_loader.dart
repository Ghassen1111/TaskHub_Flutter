import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieLoader extends StatelessWidget {
  final double? width;
  final double? height;

  const LottieLoader({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Si Lottie n'est pas disponible, on utilise une animation simple
    try {
      return SizedBox(
        width: width ?? 100,
        height: height ?? 100,
        child: Lottie.asset(
          'assets/animations/loading.json',
          width: width ?? 100,
          height: height ?? 100,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return _buildFallbackLoader();
          },
        ),
      );
    } catch (e) {
      return _buildFallbackLoader();
    }
  }

  Widget _buildFallbackLoader() {
    return SizedBox(
      width: width ?? 100,
      height: height ?? 100,
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: 3,
        ),
      ),
    );
  }
}





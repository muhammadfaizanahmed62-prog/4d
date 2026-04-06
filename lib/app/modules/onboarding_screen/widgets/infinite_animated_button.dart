import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfiniteAnimatedButton extends StatefulWidget {
  final String text;

  const InfiniteAnimatedButton({super.key, required this.text});

  @override
  State<InfiniteAnimatedButton> createState() => _InfiniteAnimatedButtonState();
}

class _InfiniteAnimatedButtonState extends State<InfiniteAnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,

      builder: (context, child) {
        double scale = 1 + (controller.value * 0.05);

        return Transform.scale(scale: scale, child: child);
      },

      child: Container(
        height: 50.h,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14.r),
          gradient: const LinearGradient(
            colors: [Color(0xff3A8DFF), Color(0xff6F7BFF)],
          ),
        ),

        child: Center(
          child: Text(
            widget.text,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

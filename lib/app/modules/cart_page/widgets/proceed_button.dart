import 'package:flutter/material.dart';

class ProceedButton extends StatefulWidget {
  const ProceedButton({super.key});

  @override
  State<ProceedButton> createState() => _ProceedButtonState();
}

class _ProceedButtonState extends State<ProceedButton>
    with SingleTickerProviderStateMixin {
  bool loading = false;

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    /// 🔥 ICON ANIMATION CONTROLLER
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // infinite animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void handleTap() async {
    if (loading) return;

    setState(() => loading = true);

    /// 🔥 FAKE DELAY (API CALL)
    await Future.delayed(const Duration(seconds: 2));

    setState(() => loading = false);

    /// 👉 YAHAN ORDER PLACE LOGIC AYGA
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "By continuing, you will receive a confirmation email.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54),
        ),

        const SizedBox(height: 14),

        GestureDetector(
          onTap: handleTap,

          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 60,
            width: double.infinity,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),

              /// 🔥 GRADIENT
              gradient: const LinearGradient(
                colors: [Color(0xff4A5BFF), Color(0xff7A8BFF)],
              ),

              /// 🔥 GLOW EFFECT
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff4A5BFF).withOpacity(0.6),
                  blurRadius: 25,
                  spreadRadius: 2,
                ),
              ],
            ),

            child: Center(
              child: loading
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// 🔥 MOVING ICON (ROCKET 🔥)
                        RotationTransition(
                          turns: _controller,
                          child: const Icon(
                            Icons.rocket_launch,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(width: 10),

                        const Text(
                          "Proceed to Order",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
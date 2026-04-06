import 'package:flutter/material.dart';

class WishlistAnimation {
  static void show(BuildContext context, {required bool isAdded}) {
    final overlay = Overlay.of(context);

    if (overlay == null) return; // ✅ FIX (no overlay error)

    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) =>
          _AnimatedHeart(isAdded: isAdded, onFinish: () => entry.remove()),
    );

    overlay.insert(entry);
  }
}

class _AnimatedHeart extends StatefulWidget {
  final bool isAdded;
  final VoidCallback onFinish;

  const _AnimatedHeart({required this.isAdded, required this.onFinish});

  @override
  State<_AnimatedHeart> createState() => _AnimatedHeartState();
}

class _AnimatedHeartState extends State<_AnimatedHeart>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scale;
  late Animation<double> opacity;
  late Animation<double> position;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    scale = Tween(
      begin: 0.6,
      end: 2.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    opacity = Tween(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    position = Tween(
      begin: 0.0,
      end: -70.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    controller.forward();

    Future.delayed(const Duration(milliseconds: 800), () {
      widget.onFinish();
    });
  }

  @override
  void dispose() {
    controller.dispose(); // ✅ memory fix
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: controller,
          builder: (_, __) {
            return Opacity(
              opacity: opacity.value,
              child: Transform.translate(
                offset: Offset(0, position.value),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      /// ❤️ ICON
                      Transform.scale(
                        scale: scale.value,
                        child: Icon(
                          widget.isAdded
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: widget.isAdded ? Colors.red : Colors.white,
                          size: 50,
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// 🔥 TEXT WITH BACKGROUND (FIXED LOOK)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.75),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.isAdded
                              ? "Added to Wishlist"
                              : "Removed from Wishlist",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            decoration: TextDecoration.none, // ✅ FIX
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

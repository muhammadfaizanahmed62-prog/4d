import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AccountItemTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool isLogout;
  final String? subtitle;
  final bool disabled;

  const AccountItemTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.subtitle,
    this.trailing,
    this.isLogout = false,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    final textColor = isLogout
        ? Colors.red
        : (isDark ? Colors.white : Colors.black);

    final subTextColor = isDark ? Colors.white70 : Colors.black54;

    final iconColor = isLogout
        ? Colors.red
        : (isDark ? Colors.white : Colors.black);

    final arrowColor = isDark ? Colors.white38 : Colors.black45;

    return ListTile(
      onTap: disabled ? null : onTap,

      leading: Icon(icon, color: iconColor),

      title: Text(
        title,
        style: TextStyle(color: textColor, fontSize: 15.sp),
      ),

      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(color: subTextColor, fontSize: 12.sp),
            )
          : null,

      trailing:
          trailing ??
          Icon(Icons.arrow_forward_ios, size: 16, color: arrowColor),
    );
  }
}

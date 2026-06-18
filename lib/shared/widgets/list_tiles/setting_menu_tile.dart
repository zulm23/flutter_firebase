import 'package:flutter/material.dart';
import 'package:flutter_store/core/constants/colors.dart';

class SettingMenuTile extends StatelessWidget {
  const SettingMenuTile({
    super.key,
    this.trailing,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
  });

  final Widget? trailing;
  final String title, subtitle;
  final IconData icon;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      mouseCursor: SystemMouseCursors.click,
      leading: Icon(icon, size: 28, color: TColors.primary),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.labelMedium),
      trailing: trailing,
      onTap: onTap,
    );
  }
}

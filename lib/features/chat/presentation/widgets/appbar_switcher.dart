import 'package:flutter/material.dart';
import '../controllers/home_controller.dart';

class AppBarSwitcher extends StatelessWidget {
  final HomeTopTab selected;
  final ValueChanged<HomeTopTab> onChanged;

  const AppBarSwitcher({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isUsers = selected == HomeTopTab.users;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Pill(
            text: "Users",
            active: isUsers,
            onTap: () => onChanged(HomeTopTab.users),
          ),
          _Pill(
            text: "Chat History",
            active: !isUsers,
            onTap: () => onChanged(HomeTopTab.history),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final bool active;
  final VoidCallback onTap;

  const _Pill({
    required this.text,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: active ? cs.primary : Colors.transparent,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? cs.onPrimary : cs.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

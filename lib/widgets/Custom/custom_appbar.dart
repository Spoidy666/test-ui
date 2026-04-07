import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String username;
  final VoidCallback onSettingsTap;

  const CustomAppBar({
    super.key,
    required this.username,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Image.asset('lib/assets/icon.png', fit: BoxFit.contain),
      ),
      title: Text(
        username,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
      ),
      actions: [
        IconButton(icon: const Icon(Icons.settings), onPressed: onSettingsTap),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

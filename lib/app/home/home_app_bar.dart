import 'package:flutter/material.dart';
import 'package:syncara/app/app_theme.dart';
import 'package:window_manager/window_manager.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DragToMoveArea(
      child: AppBar(
        toolbarHeight: 68,
        automaticallyImplyLeading: false,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 12, bottom: 12),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Padding(
              padding: const EdgeInsets.all(7),
              child: Image.asset(
                "assets/icons/syncara_mono.webp",
                color: colors.primary,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        titleSpacing: 8,
        title: Text(
          "LISTUBE",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          if (AppTheme.isDesktop) ...[
            IconButton(
              tooltip: "Minimize",
              onPressed: WindowManager.instance.minimize,
              icon: const Icon(Icons.remove_rounded),
            ),
            IconButton(
              tooltip: "Close",
              onPressed: WindowManager.instance.destroy,
              icon: const Icon(Icons.close_rounded),
            ),
            const SizedBox(width: 12),
          ],
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(68);
}

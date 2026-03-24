import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/colors.dart';
import '../models/user.dart';
import '../providers/auth_provider.dart';

class FBLAAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showLogo;
  final List<Widget>? actions;
  final Widget? leading;
  final Color backgroundColor;
  final bool showBack;

  const FBLAAppBar({
    super.key,
    this.title,
    this.showLogo = true,
    this.actions,
    this.leading,
    this.backgroundColor = FBLAColors.primary,
    this.showBack = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(52);

  @override
  Widget build(BuildContext context) {
    Widget? leadingWidget = leading;
    if (leadingWidget == null && showBack && Navigator.canPop(context)) {
      leadingWidget = IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
        onPressed: () => Navigator.pop(context),
      );
    }

    Widget centerContent;
    if (title != null) {
      centerContent = Text(
        title!,
        style: const TextStyle(
          color: FBLAColors.accent,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      );
    } else if (showLogo) {
      centerContent = GestureDetector(
        onLongPress: () => _showDebugUserSwitcher(context),
        child: const _FBLALogo(),
      );
    } else {
      centerContent = const SizedBox.shrink();
    }

    return Container(
      height: preferredSize.height + MediaQuery.of(context).padding.top,
      color: backgroundColor,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Leading
          if (leadingWidget != null)
            Positioned(left: 4, child: leadingWidget),
          // Center
          centerContent,
          // Actions
          if (actions != null)
            Positioned(
              right: 4,
              child: Row(mainAxisSize: MainAxisSize.min, children: actions!),
            ),
        ],
      ),
    );
  }

  void _showDebugUserSwitcher(BuildContext context) {
    final auth = context.read<AuthProvider>();
    showModalBottomSheet(
      context: context,
      builder: (_) => _DebugUserSwitcher(auth: auth),
    );
  }
}

class _FBLALogo extends StatelessWidget {
  const _FBLALogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Simple F logo mark
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: FBLAColors.accent,
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: const Text(
            'F',
            style: TextStyle(
              color: FBLAColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'FBLA Connect',
          style: TextStyle(
            color: FBLAColors.accent,
            fontWeight: FontWeight.bold,
            fontSize: 14,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}

class _DebugUserSwitcher extends StatelessWidget {
  final AuthProvider auth;

  const _DebugUserSwitcher({required this.auth});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            '🔧 Debug: Switch User',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        const Divider(height: 1),
        ...auth.debugUsers.map((user) => ListTile(
              leading: CircleAvatar(
                backgroundColor: FBLAColors.primary,
                child: Text(
                  user.initials,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
              title: Text(user.displayName),
              subtitle: Text(user.role.displayLabel),
              trailing: auth.currentUser?.id == user.id
                  ? const Icon(Icons.check, color: FBLAColors.primary)
                  : null,
              onTap: () async {
                await auth.switchUser(user.id);
                if (context.mounted) Navigator.pop(context);
              },
            )),
        const SizedBox(height: 16),
      ],
    );
  }
}

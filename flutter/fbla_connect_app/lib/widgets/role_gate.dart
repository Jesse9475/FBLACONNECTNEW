import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user.dart';
import '../providers/auth_provider.dart';

/// Shows [child] only if the current user's role meets [minimumRole].
/// Otherwise renders SizedBox.shrink() — NEVER shows a disabled/grayed button.
class RoleGate extends StatelessWidget {
  final UserRole minimumRole;
  final Widget child;

  const RoleGate({
    super.key,
    required this.minimumRole,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final user = context.select<AuthProvider, AppUser?>(
      (auth) => auth.currentUser,
    );
    if (user == null) return const SizedBox.shrink();
    if (user.role.level >= minimumRole.level) return child;
    return const SizedBox.shrink();
  }
}

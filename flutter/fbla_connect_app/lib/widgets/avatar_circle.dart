import 'package:flutter/material.dart';
import '../models/user.dart';
import '../theme/colors.dart';

class AvatarCircle extends StatelessWidget {
  final String? imageUrl;
  final String initials;
  final double size;
  final UserRole? role;
  final VoidCallback? onTap;

  const AvatarCircle({
    super.key,
    this.imageUrl,
    required this.initials,
    this.size = 36,
    this.role,
    this.onTap,
  });

  bool get _hasAdvisorRing =>
      role == UserRole.chapterAdvisor ||
      role == UserRole.districtAdvisor ||
      role == UserRole.admin;

  @override
  Widget build(BuildContext context) {
    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: FBLAColors.primary,
        border: _hasAdvisorRing
            ? Border.all(color: FBLAColors.accent, width: 2)
            : Border.all(color: Colors.white, width: 1.5),
      ),
      child: ClipOval(
        child: imageUrl != null && imageUrl!.isNotEmpty
            ? Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _initialsWidget(),
              )
            : _initialsWidget(),
      ),
    );

    if (onTap != null) {
      avatar = GestureDetector(onTap: onTap, child: avatar);
    }
    return avatar;
  }

  Widget _initialsWidget() {
    return Container(
      color: FBLAColors.primary,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: size / 3,
        ),
      ),
    );
  }
}

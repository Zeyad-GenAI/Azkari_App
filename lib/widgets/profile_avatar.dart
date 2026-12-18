import 'dart:io';

import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../theme/app_theme.dart';

class ProfileAvatar extends StatelessWidget {
  final double size;
  final bool editable;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    required this.size,
    this.editable = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final String photoPath = AppState.currentUser.profileImagePath;
    final Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient:
            photoPath.isEmpty ? AppTheme.brandGradient : null,
        image: photoPath.isNotEmpty
            ? DecorationImage(
                image: FileImage(File(photoPath)),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: photoPath.isEmpty
          ? Icon(Icons.person, size: size * 0.52, color: Colors.white)
          : null,
    );
    if (!editable) {
      return avatar;
    }
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppTheme.primaryBlue,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 14,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

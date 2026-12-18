import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../theme/app_theme.dart';
import '../widgets/profile_avatar.dart';
import 'account_details_screen.dart';
import 'login_screen.dart';
import 'garden_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _pickPhoto() async {
    final XFile? picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
    );
    if (picked != null) {
      AppState.setProfileImage(picked.path);
      setState(() {});
    }
  }

  void _showPhotoOptions() {
    final bool hasPhoto = AppState.currentUser.profileImagePath.isNotEmpty;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(AppTranslations.tr('change_photo')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(AppTranslations.tr('choose_from_gallery')),
                onTap: () {
                  Navigator.pop(context);
                  _pickPhoto();
                },
              ),
              if (hasPhoto)
                ListTile(
                  leading: const Icon(Icons.delete_outline),
                  title: Text(AppTranslations.tr('remove_photo')),
                  onTap: () {
                    Navigator.pop(context);
                    AppState.clearProfileImage();
                    setState(() {});
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  void _showChangeNameDialog() {
    final TextEditingController controller = TextEditingController(
      text: AppState.currentUser.fullName,
    );
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(AppTranslations.tr('change_name')),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: AppTranslations.tr('new_name'),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppTranslations.tr('cancel')),
            ),
            TextButton(
              onPressed: () {
                final String name = controller.text.trim();
                if (name.isNotEmpty) {
                  AppState.currentUser.fullName = name;
                  AppState.onUpdate?.call();
                  setState(() {});
                }
                Navigator.pop(context);
              },
              child: Text(AppTranslations.tr('save')),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color surface = AppTheme.surfaceColor(context);
    final Color border = AppTheme.borderColor(context);
    final Color cyan = AppTheme.cyanColor(context);
    final Color muted = AppTheme.secondaryTextColor(context);
    final user = AppState.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.tr('profile_title')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                ProfileAvatar(
                  size: 64,
                  editable: true,
                  onTap: _showPhotoOptions,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              user.fullName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.edit_outlined, color: cyan, size: 18),
                            onPressed: _showChangeNameDialog,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(user.email, style: TextStyle(color: muted)),
                      const SizedBox(height: 2),
                      Text(
                        user.city,
                        style: TextStyle(
                          color: cyan,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    children: [
                      Text(
                        AppState.completedToday.length.toString(),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: cyan,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppTranslations.tr('completed_stat'),
                        style: TextStyle(color: muted),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    children: [
                      Text(
                        AppState.favoriteIds.length.toString(),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: cyan,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppTranslations.tr('favorites_stat'),
                        style: TextStyle(color: muted),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          Text(
            AppTranslations.tr('settings_section'),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(Icons.language, color: cyan),
                  title: Text(AppTranslations.tr('language')),
                  subtitle: Text(
                    AppState.isArabic
                        ? AppTranslations.tr('arabic')
                        : AppTranslations.tr('english'),
                    style: TextStyle(color: muted),
                  ),
                  activeColor: Colors.white,
                  activeTrackColor: AppTheme.primaryBlue,
                  value: AppState.isArabic,
                  onChanged: (value) {
                    setState(() {
                      AppState.toggleLanguage(value);
                    });
                  },
                ),
                Divider(height: 1, color: border),
                SwitchListTile(
                  secondary: Icon(
                    AppState.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    color: cyan,
                  ),
                  title: Text(
                    AppState.isDarkMode
                        ? AppTranslations.tr('dark_mode')
                        : AppTranslations.tr('light_mode'),
                  ),
                  activeColor: Colors.white,
                  activeTrackColor: AppTheme.primaryBlue,
                  value: AppState.isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      AppState.toggleTheme(value);
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Container(
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.manage_accounts, color: cyan),
                  title: Text(AppTranslations.tr('account_details')),
                  trailing: Icon(Icons.chevron_right, color: muted),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AccountDetailsScreen(),
                      ),
                    );
                    setState(() {});
                  },
                ),
                Divider(height: 1, color: border),
                ListTile(
                  leading: Icon(Icons.park_outlined, color: cyan),
                  title: Text(AppTranslations.tr('garden_title')),
                  trailing: Icon(Icons.chevron_right, color: muted),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GardenScreen(),
                      ),
                    );
                    setState(() {});
                  },
                ),
                Divider(height: 1, color: border),
                ListTile(
                  leading:
                      const Icon(Icons.logout, color: AppTheme.roseRed),
                  title: Text(
                    AppTranslations.tr('logout'),
                    style: const TextStyle(color: AppTheme.roseRed),
                  ),
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

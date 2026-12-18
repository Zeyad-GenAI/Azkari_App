import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/app_state.dart';
import '../data/app_translations.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/profile_avatar.dart';

class AccountDetailsScreen extends StatefulWidget {
  const AccountDetailsScreen({super.key});

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _cityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: AppState.currentUser.fullName);
    _emailController = TextEditingController(text: AppState.currentUser.email);
    _phoneController = TextEditingController(text: AppState.currentUser.phone);
    _cityController = TextEditingController(text: AppState.currentUser.city);
  }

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

  void _saveChanges() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        AppState.currentUser.fullName = _nameController.text.trim();
        AppState.currentUser.email = _emailController.text.trim();
        AppState.currentUser.phone = _phoneController.text.trim();
        AppState.currentUser.city = _cityController.text.trim();
      });
      AppState.onUpdate?.call();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppTranslations.tr('saved_success')),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.tr('account_details')),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: ProfileAvatar(
                size: 82,
                editable: true,
                onTap: _showPhotoOptions,
              ),
            ),
            const SizedBox(height: 24),

            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: AppTranslations.tr('full_name'),
                prefixIcon: const Icon(Icons.person_outline),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? AppTranslations.tr('required_field')
                  : null,
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: AppTranslations.tr('email'),
                prefixIcon: const Icon(Icons.email_outlined),
              ),
              validator: (v) => v == null || !v.contains('@')
                  ? AppTranslations.tr('invalid_email')
                  : null,
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: AppTranslations.tr('phone'),
                prefixIcon: const Icon(Icons.phone_outlined),
              ),
              validator: (v) => v == null ||
                      !RegExp(r'^01[0125][0-9]{8}$').hasMatch(v.trim())
                  ? AppTranslations.tr('invalid_phone')
                  : null,
            ),
            const SizedBox(height: 14),

            TextFormField(
              controller: _cityController,
              decoration: InputDecoration(
                labelText: AppTranslations.tr('city'),
                prefixIcon: const Icon(Icons.location_city_outlined),
              ),
              validator: (v) => v == null || v.trim().isEmpty
                  ? AppTranslations.tr('required_field')
                  : null,
            ),
            const SizedBox(height: 28),

            CustomButton(
              text: AppTranslations.tr('save_changes'),
              icon: Icons.save_outlined,
              onPressed: _saveChanges,
            ),
          ],
        ),
      ),
    );
  }
}

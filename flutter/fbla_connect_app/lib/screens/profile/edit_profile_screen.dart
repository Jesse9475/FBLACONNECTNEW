import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _usernameController;
  late TextEditingController _bioController;
  late TextEditingController _schoolController;
  late TextEditingController _locationController;
  late TextEditingController _emailController;
  late int _grade;
  bool _isDirty = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().currentUser!;
    _nameController = TextEditingController(text: user.displayName);
    _usernameController = TextEditingController(text: user.username);
    _bioController = TextEditingController(text: user.bio ?? '');
    _schoolController = TextEditingController(text: user.school ?? '');
    _locationController = TextEditingController(text: user.location ?? '');
    _emailController = TextEditingController(text: user.email ?? '');
    _grade = user.grade;

    for (final c in [_nameController, _usernameController, _bioController, _schoolController, _locationController, _emailController]) {
      c.addListener(() => setState(() => _isDirty = true));
    }
  }

  @override
  void dispose() {
    for (final c in [_nameController, _usernameController, _bioController, _schoolController, _locationController, _emailController]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final profile = context.read<ProfileProvider>();
    final result = await profile.updateProfile({
      'display_name': _nameController.text.trim(),
      'username': _usernameController.text.trim(),
      'bio': _bioController.text.trim(),
      'school': _schoolController.text.trim(),
      'grade': _grade,
      'location': _locationController.text.trim(),
    });
    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile updated!')));
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileProvider>();
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Edit profile', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: profile.profileUpdating
                ? const SizedBox(width: 32, height: 32, child: CircularProgressIndicator(strokeWidth: 2, color: FBLAColors.primary))
                : TextButton(
                    onPressed: _isDirty ? _save : null,
                    child: Text('Save', style: TextStyle(color: _isDirty ? FBLAColors.primary : FBLAColors.textTertiary, fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Avatar
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: FBLAColors.primary),
                    alignment: Alignment.center,
                    child: Text(
                      context.read<AuthProvider>().currentUser!.initials,
                      style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(color: FBLAColors.primary, shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt, size: 14, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            const Center(child: Text('Change photo', style: TextStyle(color: FBLAColors.secondaryBlue, fontSize: 12))),
            const SizedBox(height: 20),
            FBLATextField(controller: _nameController, label: 'Display name', placeholder: 'Your name'),
            const SizedBox(height: 14),
            FBLATextField(controller: _usernameController, label: 'Username', placeholder: 'username',
              prefix: const Padding(padding: EdgeInsets.only(left: 12), child: Text('@', style: TextStyle(color: FBLAColors.textSecondary)))),
            const SizedBox(height: 14),
            FBLATextField(controller: _bioController, label: 'Bio', placeholder: 'Tell your chapter about you...', maxLines: 4),
            const SizedBox(height: 14),
            FBLATextField(controller: _schoolController, label: 'School', placeholder: 'Your school'),
            const SizedBox(height: 14),
            const Text('Grade', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
            const SizedBox(height: 8),
            Row(
              children: [9, 10, 11, 12].map((g) {
                final isSel = _grade == g;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() { _grade = g; _isDirty = true; }),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSel ? FBLAColors.primary : FBLAColors.bgSecondary,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: isSel ? FBLAColors.primary : FBLAColors.border, width: isSel ? 1.5 : 0.5),
                      ),
                      alignment: Alignment.center,
                      child: Text('${g}th', style: TextStyle(color: isSel ? Colors.white : FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            FBLATextField(controller: _locationController, label: 'Location', placeholder: 'City, State'),
            const SizedBox(height: 14),
            FBLATextField(controller: _emailController, label: 'Email (optional)', placeholder: 'you@example.com', keyboardType: TextInputType.emailAddress),
          ],
        ),
      ),
    );
  }
}

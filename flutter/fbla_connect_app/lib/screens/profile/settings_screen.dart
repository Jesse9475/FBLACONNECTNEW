import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifs = true;
  bool _announcements = true;
  bool _messages = true;
  bool _events = true;
  bool _onlineStatus = true;
  String _visibility = 'Everyone';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Settings', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        children: [
          _SectionHeader('Notifications'),
          _SettingsCard(children: [
            SwitchListTile(dense: true, title: const Text('Push notifications', style: TextStyle(fontSize: 14)), value: _pushNotifs, onChanged: (v) => setState(() => _pushNotifs = v), activeColor: FBLAColors.primary),
            const Divider(height: 1),
            SwitchListTile(dense: true, title: const Text('Announcement alerts', style: TextStyle(fontSize: 14)), value: _announcements, onChanged: (v) => setState(() => _announcements = v), activeColor: FBLAColors.primary),
            const Divider(height: 1),
            SwitchListTile(dense: true, title: const Text('Message notifications', style: TextStyle(fontSize: 14)), value: _messages, onChanged: (v) => setState(() => _messages = v), activeColor: FBLAColors.primary),
            const Divider(height: 1),
            SwitchListTile(dense: true, title: const Text('Event reminders', style: TextStyle(fontSize: 14)), value: _events, onChanged: (v) => setState(() => _events = v), activeColor: FBLAColors.primary),
          ]),
          _SectionHeader('Privacy'),
          _SettingsCard(children: [
            ListTile(dense: true, title: const Text('Profile visibility', style: TextStyle(fontSize: 14)), trailing: DropdownButton<String>(
              value: _visibility,
              underline: const SizedBox(),
              items: ['Everyone', 'Members only'].map((v) => DropdownMenuItem(value: v, child: Text(v, style: const TextStyle(fontSize: 13)))).toList(),
              onChanged: (v) => setState(() => _visibility = v!),
            )),
            const Divider(height: 1),
            SwitchListTile(dense: true, title: const Text('Show online status', style: TextStyle(fontSize: 14)), value: _onlineStatus, onChanged: (v) => setState(() => _onlineStatus = v), activeColor: FBLAColors.primary),
          ]),
          _SectionHeader('Account'),
          _SettingsCard(children: [
            ListTile(dense: true, title: const Text('Change phone number', style: TextStyle(fontSize: 14)), trailing: const Icon(Icons.chevron_right, size: 18, color: FBLAColors.textTertiary)),
            const Divider(height: 1),
            ListTile(dense: true, title: const Text('Linked accounts', style: TextStyle(fontSize: 14)), trailing: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.check, size: 14, color: FBLAColors.success), SizedBox(width: 4), Text('Google', style: TextStyle(fontSize: 12, color: FBLAColors.textSecondary))])),
          ]),
          _SectionHeader('About'),
          _SettingsCard(children: [
            ListTile(dense: true, title: const Text('Terms of Service', style: TextStyle(fontSize: 14)), trailing: const Icon(Icons.chevron_right, size: 18, color: FBLAColors.textTertiary)),
            const Divider(height: 1),
            ListTile(dense: true, title: const Text('Privacy Policy', style: TextStyle(fontSize: 14)), trailing: const Icon(Icons.chevron_right, size: 18, color: FBLAColors.textTertiary)),
            const Divider(height: 1),
            const ListTile(dense: true, title: Text('Version', style: TextStyle(fontSize: 14)), trailing: Text('1.0.0 (build 1)', style: TextStyle(fontSize: 12, color: FBLAColors.textSecondary))),
          ]),
          _SectionHeader('Danger Zone'),
          _SettingsCard(children: [
            ListTile(
              dense: true,
              title: const Text('Delete account', style: TextStyle(fontSize: 14, color: FBLAColors.error)),
              onTap: () => showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Delete account?'),
                  content: const Text('This action is permanent and cannot be undone. All your data will be deleted.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Delete', style: TextStyle(color: FBLAColors.error))),
                  ],
                ),
              ),
            ),
          ]),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(title.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: FBLAColors.textTertiary, letterSpacing: 0.5)),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FBLAColors.border, width: 0.5),
      ),
      child: Column(children: children),
    );
  }
}

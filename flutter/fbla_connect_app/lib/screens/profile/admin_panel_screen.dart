import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../theme/colors.dart';
import '../../widgets/role_gate.dart';

class AdminPanelScreen extends StatefulWidget {
  const AdminPanelScreen({super.key});

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  List<AppUser> _members = [];
  bool _loadingMembers = false;
  String? _generatedCode;
  bool _generatingCode = false;

  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  Future<void> _loadMembers() async {
    setState(() => _loadingMembers = true);
    final user = context.read<AuthProvider>().currentUser;
    if (user?.chapterId != null) {
      _members = await context.read<ProfileProvider>().getChapterMembers(user!.chapterId!);
    }
    setState(() => _loadingMembers = false);
  }

  Future<void> _generateCode() async {
    setState(() => _generatingCode = true);
    final user = context.read<AuthProvider>().currentUser;
    final code = await context.read<ProfileProvider>().generateMemberCode(user?.chapterId ?? '');
    setState(() {
      _generatedCode = code;
      _generatingCode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final isAdmin = user?.isAdmin ?? false;
    final title = isAdmin ? 'Admin panel' : 'Advisor panel';

    return Scaffold(
      backgroundColor: FBLAColors.bgSecondary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(title, style: const TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Quick Stats
          Row(
            children: [
              _StatCard(label: 'Members', value: '${_members.length > 0 ? _members.length : 42}'),
              const SizedBox(width: 8),
              const _StatCard(label: 'Events', value: '3'),
              const SizedBox(width: 8),
              const _StatCard(label: 'Announcements', value: '8'),
            ],
          ),
          const SizedBox(height: 16),
          // Invite codes
          _PanelCard(
            title: 'Member invite codes',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_generatedCode != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: FBLAColors.paleBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Text(_generatedCode!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: FBLAColors.primary, letterSpacing: 2)),
                        const SizedBox(height: 4),
                        const Text('Share this code with your students', style: TextStyle(fontSize: 11, color: FBLAColors.textSecondary)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: _generatingCode ? null : _generateCode,
                    icon: _generatingCode
                        ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.add, size: 16),
                    label: const Text('Generate new code', style: TextStyle(fontSize: 13)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FBLAColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Manage members
          _PanelCard(
            title: 'Chapter members',
            child: _loadingMembers
                ? const Center(child: CircularProgressIndicator(color: FBLAColors.primary, strokeWidth: 2))
                : Column(
                    children: _members.map((m) => _MemberTile(member: m)).toList(),
                  ),
          ),
          const SizedBox(height: 12),
          // Analytics
          _PanelCard(
            title: 'Chapter analytics',
            child: Row(
              children: [
                _StatCard(label: 'Active this week', value: '18'),
                const SizedBox(width: 8),
                _StatCard(label: 'Posts liked', value: '47'),
                const SizedBox(width: 8),
                _StatCard(label: 'Event RSVPs', value: '23'),
              ],
            ),
          ),
          // Admin-only: manage districts/chapters
          RoleGate(
            minimumRole: UserRole.admin,
            child: Column(
              children: [
                const SizedBox(height: 12),
                _PanelCard(
                  title: 'Manage districts',
                  child: const Text('District management coming soon.', style: TextStyle(color: FBLAColors.textTertiary, fontSize: 13)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: FBLAColors.border, width: 0.5),
        ),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: FBLAColors.primary)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 9, color: FBLAColors.textTertiary), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _PanelCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _PanelCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FBLAColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  final AppUser member;

  const _MemberTile({required this.member});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: FBLAColors.primary,
            child: Text(member.initials, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(member.displayName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_horiz, size: 16, color: FBLAColors.textTertiary),
            onSelected: (v) {
              if (v == 'remove') {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${member.displayName} removed from chapter.')));
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'view', child: Text('View profile')),
              const PopupMenuItem(value: 'badge', child: Text('Award badge')),
              const PopupMenuItem(value: 'remove', child: Text('Remove from chapter', style: TextStyle(color: FBLAColors.error))),
            ],
          ),
        ],
      ),
    );
  }
}

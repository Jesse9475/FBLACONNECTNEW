import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import '../../../providers/profile_provider.dart';
import '../../../router/route_paths.dart';
import '../../../theme/colors.dart';
import '../../../widgets/fbla_button.dart';
import '../../../widgets/fbla_text_field.dart';
import 'name_avatar_screen.dart';

class ChapterCodeScreen extends StatefulWidget {
  const ChapterCodeScreen({super.key});

  @override
  State<ChapterCodeScreen> createState() => _ChapterCodeScreenState();
}

class _ChapterCodeScreenState extends State<ChapterCodeScreen> {
  final _searchController = TextEditingController();
  final _codeController = TextEditingController();
  List<dynamic> _chapters = [];
  String? _selectedChapterName;
  String? _selectedChapterId;
  bool _searching = false;
  String? _error;
  bool _verifying = false;

  @override
  void dispose() {
    _searchController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _search(String query) async {
    if (query.isEmpty) {
      setState(() => _chapters = []);
      return;
    }
    setState(() => _searching = true);
    final results = await context.read<ProfileProvider>().searchChapters(query);
    setState(() {
      _chapters = results;
      _searching = false;
    });
  }

  Future<void> _verify() async {
    if (_selectedChapterId == null) {
      setState(() => _error = 'Select your chapter first');
      return;
    }
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      setState(() => _error = 'Enter your invite code');
      return;
    }
    setState(() {
      _verifying = true;
      _error = null;
    });
    try {
      // Mock verification
      if (code.toUpperCase() != 'WEST24') {
        throw Exception('Invalid code. Use WEST24 for demo.');
      }
      setState(() => _verifying = false);
      if (mounted) context.push(Routes.memberInterests);
    } catch (e) {
      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _verifying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: FBLAColors.textPrimary, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OnboardingHeader(step: 3, total: 5),
              const SizedBox(height: 24),
              const Text('Join your chapter', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'Search for your chapter and enter the invite code from your advisor.',
                style: TextStyle(color: FBLAColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 24),
              FBLATextField(
                controller: _searchController,
                placeholder: 'Search chapters...',
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Icon(Icons.search, size: 18, color: FBLAColors.textTertiary),
                ),
                onChanged: _search,
              ),
              if (_selectedChapterName != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: FBLAColors.paleBlue,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: FBLAColors.secondaryBlue, width: 0.5),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: FBLAColors.primary, size: 18),
                      const SizedBox(width: 8),
                      Text(_selectedChapterName!, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => setState(() {
                          _selectedChapterName = null;
                          _selectedChapterId = null;
                          _searchController.clear();
                        }),
                        child: const Icon(Icons.close, size: 16, color: FBLAColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ] else if (_chapters.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  constraints: const BoxConstraints(maxHeight: 180),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: FBLAColors.border, width: 0.5),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: _chapters.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final chapter = _chapters[i];
                      return ListTile(
                        dense: true,
                        title: Text(chapter.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        subtitle: Text(chapter.school, style: const TextStyle(fontSize: 11)),
                        onTap: () => setState(() {
                          _selectedChapterName = chapter.name;
                          _selectedChapterId = chapter.id;
                          _chapters = [];
                          _searchController.text = chapter.name;
                        }),
                      );
                    },
                  ),
                ),
              ],
              const SizedBox(height: 20),
              const Text('Invite code', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
              const SizedBox(height: 8),
              FBLATextField(
                controller: _codeController,
                placeholder: 'WEST24',
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _verify(),
              ),
              const SizedBox(height: 4),
              const Text('Demo: Use code WEST24', style: TextStyle(color: FBLAColors.textTertiary, fontSize: 11)),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, style: const TextStyle(color: FBLAColors.error, fontSize: 12)),
              ],
              const Spacer(),
              FBLAButton(
                text: 'Join chapter',
                isFullWidth: true,
                isLoading: _verifying,
                onPressed: _verifying ? null : _verify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/feed_provider.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_text_field.dart';

class NewPostScreen extends StatefulWidget {
  const NewPostScreen({super.key});

  @override
  State<NewPostScreen> createState() => _NewPostScreenState();
}

class _NewPostScreenState extends State<NewPostScreen> {
  final _captionController = TextEditingController();
  String _scope = 'chapter';
  bool _isPublic = true;
  bool _posting = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _post() async {
    if (_captionController.text.trim().isEmpty) return;
    setState(() => _posting = true);
    final result = await context.read<FeedProvider>().createPost({
      'caption': _captionController.text.trim(),
      'scope': _scope,
      'is_public': _isPublic,
    });
    if (mounted) {
      if (result != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post shared!')),
        );
        context.pop();
      } else {
        setState(() => _posting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canPost = _captionController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: TextButton(
          onPressed: () => context.pop(),
          child: const Text('Cancel', style: TextStyle(color: FBLAColors.textSecondary)),
        ),
        title: const Text('New post', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _posting
                ? const SizedBox(width: 32, height: 32, child: CircularProgressIndicator(strokeWidth: 2, color: FBLAColors.primary))
                : TextButton(
                    onPressed: canPost ? _post : null,
                    child: Text(
                      'Post',
                      style: TextStyle(
                        color: canPost ? FBLAColors.primary : FBLAColors.textTertiary,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FBLATextField(
              controller: _captionController,
              placeholder: 'Share something with your chapter...',
              maxLines: 8,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            // Scope selector
            const Text('Visibility', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
            const SizedBox(height: 8),
            Row(
              children: [
                _ScopeChip(label: 'Chapter', value: 'chapter', current: _scope, onTap: (v) => setState(() => _scope = v)),
                const SizedBox(width: 8),
                _ScopeChip(label: 'District', value: 'district', current: _scope, onTap: (v) => setState(() => _scope = v)),
              ],
            ),
            const SizedBox(height: 16),
            // Media attach placeholder
            GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Media upload coming soon!')),
              ),
              child: Container(
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: FBLAColors.border, width: 1, style: BorderStyle.solid),
                  color: FBLAColors.bgSecondary,
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate_outlined, color: FBLAColors.textTertiary, size: 28),
                    SizedBox(height: 4),
                    Text('Attach photo', style: TextStyle(color: FBLAColors.textTertiary, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScopeChip extends StatelessWidget {
  final String label;
  final String value;
  final String current;
  final ValueChanged<String> onTap;

  const _ScopeChip({required this.label, required this.value, required this.current, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isSelected = current == value;
    return GestureDetector(
      onTap: () => onTap(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? FBLAColors.primary : FBLAColors.bgSecondary,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? FBLAColors.primary : FBLAColors.border, width: isSelected ? 1.5 : 0.5),
        ),
        child: Text(
          label,
          style: TextStyle(color: isSelected ? Colors.white : FBLAColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

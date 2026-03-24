import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/hub_provider.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_text_field.dart';

class NewResourceScreen extends StatefulWidget {
  const NewResourceScreen({super.key});

  @override
  State<NewResourceScreen> createState() => _NewResourceScreenState();
}

class _NewResourceScreenState extends State<NewResourceScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  String _category = 'Study guides';
  String _visibility = 'members';
  bool _creating = false;

  static const _categories = ['Study guides', 'Templates', 'Events', 'Practice', 'Other'];

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  bool get _canCreate => _titleController.text.trim().isNotEmpty && _bodyController.text.trim().isNotEmpty;

  Future<void> _create() async {
    if (!_canCreate) return;
    setState(() => _creating = true);
    final item = await context.read<HubProvider>().createItem({
      'title': _titleController.text.trim(),
      'body': _bodyController.text.trim(),
      'category': _category,
      'visibility': _visibility,
    });
    if (mounted) {
      if (item != null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Resource created!')));
        context.pop();
      } else {
        setState(() => _creating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FBLAColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: FBLAColors.bgPrimary,
        elevation: 0,
        leading: TextButton(
          onPressed: () => context.pop(),
          child: const Text('Cancel', style: TextStyle(color: FBLAColors.textSecondary)),
        ),
        title: const Text('New resource', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _creating
                ? const SizedBox(width: 32, height: 32, child: CircularProgressIndicator(strokeWidth: 2, color: FBLAColors.primary))
                : TextButton(
                    onPressed: _canCreate ? _create : null,
                    child: Text('Create', style: TextStyle(color: _canCreate ? FBLAColors.primary : FBLAColors.textTertiary, fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FBLATextField(controller: _titleController, label: 'Title', placeholder: 'Resource title', onChanged: (_) => setState(() {})),
            const SizedBox(height: 16),
            const Text('Category', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _category,
              items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) => setState(() => _category = v!),
              decoration: InputDecoration(
                filled: true,
                fillColor: FBLAColors.bgSecondary,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: FBLAColors.border, width: 0.5)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
            const SizedBox(height: 16),
            FBLATextField(
              controller: _bodyController,
              label: 'Description',
              placeholder: 'Describe this resource...',
              maxLines: 8,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            const Text('Visibility', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
            const SizedBox(height: 8),
            Row(
              children: [
                _VisChip(label: 'Members only', value: 'members', current: _visibility, onTap: (v) => setState(() => _visibility = v)),
                const SizedBox(width: 8),
                _VisChip(label: 'Public', value: 'public', current: _visibility, onTap: (v) => setState(() => _visibility = v)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _VisChip extends StatelessWidget {
  final String label, value, current;
  final ValueChanged<String> onTap;
  const _VisChip({required this.label, required this.value, required this.current, required this.onTap});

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
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : FBLAColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

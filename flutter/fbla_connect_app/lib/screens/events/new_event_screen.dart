import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/events_provider.dart';
import '../../theme/colors.dart';
import '../../widgets/fbla_text_field.dart';

class NewEventScreen extends StatefulWidget {
  const NewEventScreen({super.key});

  @override
  State<NewEventScreen> createState() => _NewEventScreenState();
}

class _NewEventScreenState extends State<NewEventScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _locationController = TextEditingController();
  DateTime _startDate = DateTime.now().add(const Duration(days: 7));
  DateTime _endDate = DateTime.now().add(const Duration(days: 7));
  String _scope = 'chapter';
  bool _creating = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  bool get _canCreate => _titleController.text.trim().isNotEmpty;

  Future<void> _create() async {
    if (!_canCreate) return;
    setState(() => _creating = true);
    final event = await context.read<EventsProvider>().createEvent({
      'title': _titleController.text.trim(),
      'description': _descController.text.trim(),
      'location': _locationController.text.trim(),
      'start_date': _startDate,
      'end_date': _endDate,
      'scope': _scope,
    });
    if (mounted) {
      if (event != null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Event created!')));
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
        title: const Text('New event', style: TextStyle(color: FBLAColors.textPrimary, fontWeight: FontWeight.bold)),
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
            FBLATextField(controller: _titleController, label: 'Event title', placeholder: 'Business Plan Competition', onChanged: (_) => setState(() {})),
            const SizedBox(height: 14),
            FBLATextField(controller: _descController, label: 'Description', placeholder: 'Describe this event...', maxLines: 5),
            const SizedBox(height: 14),
            FBLATextField(controller: _locationController, label: 'Location', placeholder: 'Lincoln HS, Room 204'),
            const SizedBox(height: 14),
            _DateRow(label: 'Start date', date: _startDate, onChanged: (d) => setState(() => _startDate = d)),
            const SizedBox(height: 10),
            _DateRow(label: 'End date', date: _endDate, onChanged: (d) => setState(() => _endDate = d)),
            const SizedBox(height: 14),
            const Text('Scope', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary)),
            const SizedBox(height: 8),
            Row(
              children: [
                _ScopeChip(label: 'Chapter', value: 'chapter', current: _scope, onTap: (v) => setState(() => _scope = v)),
                const SizedBox(width: 8),
                _ScopeChip(label: 'District', value: 'district', current: _scope, onTap: (v) => setState(() => _scope = v)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DateRow extends StatelessWidget {
  final String label;
  final DateTime date;
  final ValueChanged<DateTime> onChanged;

  const _DateRow({required this.label, required this.date, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: FBLAColors.textSecondary))),
        GestureDetector(
          onTap: () async {
            final d = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (d != null) onChanged(d);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: FBLAColors.bgSecondary,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: FBLAColors.border, width: 0.5),
            ),
            child: Text(
              '${_months[date.month - 1]} ${date.day}, ${date.year}',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
}

class _ScopeChip extends StatelessWidget {
  final String label, value, current;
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
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : FBLAColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

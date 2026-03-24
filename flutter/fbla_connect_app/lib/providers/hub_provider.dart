import 'package:flutter/foundation.dart';
import '../models/hub_item.dart';
import '../services/i_api_service.dart';

class HubProvider extends ChangeNotifier {
  final IApiService api;

  HubProvider({required this.api});

  List<HubItem> _items = [];
  List<HubItem> _filteredItems = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _isLoading = false;
  String? _error;

  List<HubItem> get items => _filteredItems.isEmpty && _searchQuery.isEmpty && _selectedCategory == 'All'
      ? _items
      : _filteredItems;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  List<String> get categories {
    final cats = _items.map((i) => i.category).toSet().toList();
    cats.sort();
    return ['All', ...cats];
  }

  Future<void> loadItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _items = await api.getHubItems();
      _applyFilters();
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
    }

    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    var filtered = List<HubItem>.from(_items);
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      filtered = filtered
          .where((item) =>
              item.title.toLowerCase().contains(q) ||
              item.body.toLowerCase().contains(q) ||
              item.category.toLowerCase().contains(q) ||
              item.authorName.toLowerCase().contains(q))
          .toList();
    }
    if (_selectedCategory != 'All') {
      filtered = filtered
          .where((item) =>
              item.category.toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }
    _filteredItems = filtered;
  }

  Future<HubItem?> createItem(Map<String, dynamic> data) async {
    try {
      final item = await api.createHubItem(data);
      _items.insert(0, item);
      _applyFilters();
      notifyListeners();
      return item;
    } catch (e) {
      _error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return null;
    }
  }

  bool get hasResults =>
      _searchQuery.isNotEmpty || _selectedCategory != 'All'
          ? _filteredItems.isNotEmpty
          : _items.isNotEmpty;
}

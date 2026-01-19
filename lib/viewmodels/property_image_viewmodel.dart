import 'package:flutter/material.dart';
import '../models/property_image.dart';
import '../repositories/property_image/property_image_repository.dart';

class PropertyimageViewModel extends ChangeNotifier {
  final PropertyimageRepository _repository;

  PropertyimageViewModel(this._repository);

  List<Propertyimage> _items = [];
  List<Propertyimage> _filteredItems = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  
  // Pagination State
  int _currentPage = 0;
  final int _pageSize = 20;
  bool _hasMore = true;

  List<Propertyimage> get items => _items;
  List<Propertyimage> get filteredItems => _filteredItems;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  int get currentPage => _currentPage;
  int get pageSize => _pageSize;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> loadItems({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 0;
      _hasMore = true;
      _items.clear();
      _filteredItems.clear();
    }

    if (_isLoading || (!_hasMore && !refresh)) return;

    _setLoading(true);
    try {
      final offset = _currentPage * _pageSize;
      List<Propertyimage> newItems;
      if (_searchQuery.isEmpty) {
        newItems = await _repository.getPaginated(_pageSize, offset);
      } else {
        newItems = await _repository.searchPaginated(_searchQuery, _pageSize, offset);
      }
      
      if (newItems.length < _pageSize) {
        _hasMore = false;
      }
      
      if (refresh) {
        _items.clear();
        _filteredItems.clear();
      }

      _items = newItems;
      _filteredItems = _items;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to load items';
    }
    _setLoading(false);
  }
  
  Future<void> nextPage() async {
    if (!_hasMore || _isLoading) return;
    print('PropertyimageViewModel.nextPage called: currentPage=$_currentPage');
    _currentPage++;
    await loadItems();
  }

  Future<void> previousPage() async {
    if (_currentPage <= 0 || _isLoading) return;
    print('PropertyimageViewModel.previousPage called: currentPage=$_currentPage');
    _currentPage--;
    // Reset hasMore if we go back, assuming previous pages are always full/valid
    _hasMore = true;
    await loadItems();
  }

  Future<Propertyimage?> createItem(Propertyimage item) async {
    _setLoading(true);
    try {
      final createdItem = await _repository.create(item);
    if (createdItem != null) {
        _items.insert(0, createdItem);
        _filteredItems = _items;
        notifyListeners();
      }
    
      _errorMessage = null;
      _setLoading(false);
      await loadItems(refresh: true);
      return createdItem;
    } catch (e) {
      _errorMessage = 'Failed to create item';
      _setLoading(false);
      return null;
    }
  }

  Future<bool> updateItem(Propertyimage item) async {
    _setLoading(true);
    try {
      await _repository.update(item);
    final idx = _items.indexWhere((e) => e.id == item.id);
      if (idx != -1) {
        _items[idx] = item;
        _filteredItems = _items;
        notifyListeners();
      }
    
      _errorMessage = null;
      _setLoading(false);
      await loadItems();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update item';
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteItem(int id) async {
    _setLoading(true);
    try {
      await _repository.delete(id);
    _items.removeWhere((e) => e.id == id);
    _filteredItems = _items;
    notifyListeners();
    
      _errorMessage = null;
      _setLoading(false);
      await loadItems();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to delete item';
      _setLoading(false);
      return false;
    }
  }

  Future<Propertyimage?> getItemById(int id) async {
    try {
      return await _repository.getById(id);
    } catch (e) {
      _errorMessage = 'Failed to load item';
      notifyListeners();
      return null;
    }
  }

  void searchItems(String query) {
    _searchQuery = query;
    _currentPage = 0;
    _hasMore = true;
    loadItems(refresh: true);
  }
  void setPage(int page) {
    _currentPage = page;
    loadItems();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}

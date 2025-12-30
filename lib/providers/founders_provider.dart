import 'package:flutter/material.dart';
import '../data/models/founder_model.dart';
import '../data/static_data.dart';

class FoundersProvider extends ChangeNotifier {
  List<FounderModel> _founders = [];
  List<FounderModel> _filteredFounders = [];
  String _searchQuery = '';
  String? _selectedRole;
  String? _selectedLocation;
  bool _isLoading = false;

  List<FounderModel> get founders => _filteredFounders.isEmpty && _searchQuery.isEmpty && _selectedRole == null && _selectedLocation == null
      ? _founders
      : _filteredFounders;
  String get searchQuery => _searchQuery;
  String? get selectedRole => _selectedRole;
  String? get selectedLocation => _selectedLocation;
  bool get isLoading => _isLoading;

  List<String> get availableRoles {
    final roles = _founders.map((f) => f.role).toSet().toList();
    roles.sort();
    return roles;
  }

  List<String> get availableLocations {
    final locations = _founders.map((f) => f.location).toSet().toList();
    locations.sort();
    return locations;
  }

  void loadFounders() {
    _isLoading = true;
    notifyListeners();

    _founders = StaticData.founders;
    _filteredFounders = List.from(_founders);
    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setRoleFilter(String? role) {
    _selectedRole = role;
    _applyFilters();
  }

  void setLocationFilter(String? location) {
    _selectedLocation = location;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedRole = null;
    _selectedLocation = null;
    _filteredFounders = List.from(_founders);
    notifyListeners();
  }

  void _applyFilters() {
    _filteredFounders = _founders.where((founder) {
      final matchesSearch = _searchQuery.isEmpty ||
          founder.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          founder.company.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          founder.role.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          founder.expertise.any((e) => e.toLowerCase().contains(_searchQuery.toLowerCase()));

      final matchesRole = _selectedRole == null || founder.role == _selectedRole;
      final matchesLocation = _selectedLocation == null || founder.location == _selectedLocation;

      return matchesSearch && matchesRole && matchesLocation;
    }).toList();
    notifyListeners();
  }
}

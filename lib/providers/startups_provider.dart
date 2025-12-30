import 'package:flutter/material.dart';
import '../data/models/startup_model.dart';
import '../data/static_data.dart';

class StartupsProvider extends ChangeNotifier {
  List<StartupModel> _startups = [];
  List<StartupModel> _filteredStartups = [];
  String _searchQuery = '';
  String? _selectedIndustry;
  String? _selectedStage;
  bool _isLoading = false;

  List<StartupModel> get startups => _filteredStartups.isEmpty && _searchQuery.isEmpty && _selectedIndustry == null && _selectedStage == null
      ? _startups
      : _filteredStartups;
  String get searchQuery => _searchQuery;
  String? get selectedIndustry => _selectedIndustry;
  String? get selectedStage => _selectedStage;
  bool get isLoading => _isLoading;

  List<String> get availableIndustries {
    final industries = _startups.map((s) => s.industry).toSet().toList();
    industries.sort();
    return industries;
  }

  List<String> get availableStages {
    final stages = _startups.map((s) => s.stage).toSet().toList();
    return stages;
  }

  void loadStartups() {
    _isLoading = true;
    notifyListeners();

    _startups = StaticData.startups;
    _filteredStartups = List.from(_startups);
    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setIndustryFilter(String? industry) {
    _selectedIndustry = industry;
    _applyFilters();
  }

  void setStageFilter(String? stage) {
    _selectedStage = stage;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedIndustry = null;
    _selectedStage = null;
    _filteredStartups = List.from(_startups);
    notifyListeners();
  }

  void _applyFilters() {
    _filteredStartups = _startups.where((startup) {
      final matchesSearch = _searchQuery.isEmpty ||
          startup.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          startup.tagline.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          startup.industry.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          startup.tags.any((t) => t.toLowerCase().contains(_searchQuery.toLowerCase()));

      final matchesIndustry = _selectedIndustry == null || startup.industry == _selectedIndustry;
      final matchesStage = _selectedStage == null || startup.stage == _selectedStage;

      return matchesSearch && matchesIndustry && matchesStage;
    }).toList();
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import '../data/models/event_model.dart';
import '../data/static_data.dart';

class EventsProvider extends ChangeNotifier {
  List<EventModel> _events = [];
  List<EventModel> _filteredEvents = [];
  String _searchQuery = '';
  String? _selectedType;
  DateTime? _selectedDate;
  bool _isLoading = false;

  List<EventModel> get events => _filteredEvents.isEmpty && _searchQuery.isEmpty && _selectedType == null && _selectedDate == null
      ? _events
      : _filteredEvents;
  String get searchQuery => _searchQuery;
  String? get selectedType => _selectedType;
  DateTime? get selectedDate => _selectedDate;
  bool get isLoading => _isLoading;

  List<String> get availableTypes {
    final types = _events.map((e) => e.type).toSet().toList();
    types.sort();
    return types;
  }

  void loadEvents() {
    _isLoading = true;
    notifyListeners();

    _events = StaticData.events;
    _filteredEvents = List.from(_events);
    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setTypeFilter(String? type) {
    _selectedType = type;
    _applyFilters();
  }

  void setDateFilter(DateTime? date) {
    _selectedDate = date;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedType = null;
    _selectedDate = null;
    _filteredEvents = List.from(_events);
    notifyListeners();
  }

  void _applyFilters() {
    _filteredEvents = _events.where((event) {
      final matchesSearch = _searchQuery.isEmpty ||
          event.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          event.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          event.host.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesType = _selectedType == null || event.type == _selectedType;
      
      bool matchesDate = true;
      if (_selectedDate != null) {
        matchesDate = event.dateTime.year == _selectedDate!.year &&
            event.dateTime.month == _selectedDate!.month &&
            event.dateTime.day == _selectedDate!.day;
      }

      return matchesSearch && matchesType && matchesDate;
    }).toList();
    notifyListeners();
  }
}

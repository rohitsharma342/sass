import 'package:flutter/material.dart';
import '../data/models/post_model.dart';
import '../data/static_data.dart';

class PostsProvider extends ChangeNotifier {
  List<PostModel> _posts = [];
  List<PostModel> _filteredPosts = [];
  String _searchQuery = '';
  String? _selectedTag;
  bool _isLoading = false;

  List<PostModel> get posts => _filteredPosts.isEmpty && _searchQuery.isEmpty && _selectedTag == null
      ? _posts
      : _filteredPosts;
  String get searchQuery => _searchQuery;
  String? get selectedTag => _selectedTag;
  bool get isLoading => _isLoading;

  List<String> get availableTags {
    final tags = <String>{};
    for (final post in _posts) {
      tags.addAll(post.tags);
    }
    final tagList = tags.toList();
    tagList.sort();
    return tagList;
  }

  void loadPosts() {
    _isLoading = true;
    notifyListeners();

    _posts = StaticData.posts;
    _filteredPosts = List.from(_posts);
    _isLoading = false;
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void setTagFilter(String? tag) {
    _selectedTag = tag;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedTag = null;
    _filteredPosts = List.from(_posts);
    notifyListeners();
  }

  void _applyFilters() {
    _filteredPosts = _posts.where((post) {
      final matchesSearch = _searchQuery.isEmpty ||
          post.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          post.authorName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          post.tags.any((t) => t.toLowerCase().contains(_searchQuery.toLowerCase()));

      final matchesTag = _selectedTag == null || post.tags.contains(_selectedTag);

      return matchesSearch && matchesTag;
    }).toList();
    notifyListeners();
  }

  void likePost(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      notifyListeners();
    }
  }
}

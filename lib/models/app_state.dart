import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  bool _isDarkMode = false;
  int _selectedIndex = 0;
  String _searchQuery = '';
  List<TableItem> _tableData = [];
  List<GalleryItem> _galleryItems = [];

  bool get isDarkMode => _isDarkMode;
  int get selectedIndex => _selectedIndex;
  String get searchQuery => _searchQuery;
  List<TableItem> get tableData => _tableData;
  List<GalleryItem> get galleryItems => _galleryItems;

  AppState() {
    _initializeData();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void _initializeData() {
    // Initialize table data
    _tableData = List.generate(50, (index) => TableItem(
      id: index + 1,
      name: 'User ${index + 1}',
      email: 'user${index + 1}@example.com',
      status: ['Active', 'Inactive', 'Pending'][index % 3],
      joinDate: DateTime.now().subtract(Duration(days: index * 7)),
      revenue: (index + 1) * 1000.0 + (index % 10) * 100,
    ));

    // Initialize gallery items
    _galleryItems = List.generate(24, (index) => GalleryItem(
      id: index + 1,
      title: 'Project ${index + 1}',
      description: 'This is a sample project description for item ${index + 1}',
      imageUrl: 'https://picsum.photos/400/300?random=$index',
      category: ['Design', 'Development', 'Marketing'][index % 3],
      createdAt: DateTime.now().subtract(Duration(days: index * 2)),
    ));
  }

  void addTableItem(TableItem item) {
    _tableData.insert(0, item);
    notifyListeners();
  }

  void updateTableItem(int index, TableItem item) {
    if (index >= 0 && index < _tableData.length) {
      _tableData[index] = item;
      notifyListeners();
    }
  }

  void deleteTableItem(int index) {
    if (index >= 0 && index < _tableData.length) {
      _tableData.removeAt(index);
      notifyListeners();
    }
  }
}

class TableItem {
  final int id;
  final String name;
  final String email;
  final String status;
  final DateTime joinDate;
  final double revenue;

  TableItem({
    required this.id,
    required this.name,
    required this.email,
    required this.status,
    required this.joinDate,
    required this.revenue,
  });
}

class GalleryItem {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String category;
  final DateTime createdAt;

  GalleryItem({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.createdAt,
  });
}
import 'items_model.dart';

class PaginationModel {
  final int lastVisiblePage;
  final bool hasNextPage;
  final int currentPage;
  final ItemsModel items;

  const PaginationModel({
    required this.lastVisiblePage,
    required this.hasNextPage,
    required this.currentPage,
    required this.items,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      lastVisiblePage: json['last_visible_page'] ?? 0,
      hasNextPage: json['has_next_page'] ?? false,
      currentPage: json['current_page'] ?? 0,
      items: ItemsModel.fromJson(json['items'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'last_visible_page': lastVisiblePage,
      'has_next_page': hasNextPage,
      'current_page': currentPage,
      'items': items.toJson(),
    };
  }
}
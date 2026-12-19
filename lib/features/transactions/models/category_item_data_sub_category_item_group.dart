part of 'category_item_data.dart';

class SubCategoryItem {
  final String name;
  final IconData icon;
  final Color color;

  const SubCategoryItem({
    required this.name,
    required this.icon,
    required this.color,
  });
}

class CategoryItemData {
  final String name;
  final IconData icon;
  final Color color;
  final List<SubCategoryItem> subCategories;

  const CategoryItemData({
    required this.name,
    required this.icon,
    required this.color,
    this.subCategories = const [],
  });
}

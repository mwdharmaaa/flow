part of 'choose_category_modal.dart';

extension ChooseCategoryModalStateMethodsPart3 on _ChooseCategoryModalState {
  List<Widget> _buildCategoryItems(bool isDark) {
    final categories = _getFilteredCategories();
    return categories.map((cat) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildItemTile(
            title: cat.name,
            icon: cat.icon,
            color: cat.color,
            isDark: isDark,
            onTap: () => _onCategorySelected(_activeTab, cat.name),
          ),
          if (cat.subCategories.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 1.5,
                      margin: const EdgeInsets.only(top: 2, bottom: 8),
                      color: isDark
                          ? AppTheme.darkBorderSubtle
                          : const Color(0xFFCBD5E1),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        children: cat.subCategories.map((sub) {
                          return _buildItemTile(
                            title: sub.name,
                            icon: sub.icon,
                            color: sub.color,
                            isDark: isDark,
                            isSub: true,
                            onTap: () => _onCategorySelected(_activeTab, sub.name),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Divider(
            height: 1,
            thickness: 1,
            color: isDark ? AppTheme.darkBorderSubtle : const Color(0xFFF1F5F9),
          ),
        ],
      );
    }).toList();
  }

  Widget _buildItemTile({
    required String title,
    required IconData icon,
    required Color color,
    required bool isDark,
    required VoidCallback onTap,
    bool isSub = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppTheme.borderRadius(isDark, 10),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: isSub ? 8 : 10),
        child: Row(
          children: [
            Container(
              width: isSub ? 32 : 40,
              height: isSub ? 32 : 40,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: isSub ? 16 : 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: isSub ? 13 : 15,
                  fontWeight: isSub ? FontWeight.w500 : FontWeight.w600,
                  color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF0F172A),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

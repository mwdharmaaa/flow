part of 'choose_category_modal.dart';

extension ChooseCategoryModalStateMethodsPart2 on _ChooseCategoryModalState {
  Widget _buildSearchBar(bool isDark) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkBgElevated : const Color(0xFFF8FAFC),
        borderRadius: AppTheme.borderRadius(isDark, 24),
        border: Border.all(
          color: isDark ? AppTheme.darkBorderSubtle : const Color(0xFFF1F5F9),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            size: 19,
            color: isDark ? AppTheme.darkTextSecondary : const Color(0xFF64748B),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (val) => setState(() => _searchQuery = val.trim()),
              style: TextStyle(
                fontSize: 13,
                color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF0F172A),
              ),
              decoration: InputDecoration(
                hintText: 'Search categories',
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: isDark ? AppTheme.darkTextSecondary : const Color(0xFF94A3B8),
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_searchQuery.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                setState(() => _searchQuery = '');
              },
              child: Icon(
                Icons.close_rounded,
                size: 16,
                color: isDark ? AppTheme.darkTextSecondary : const Color(0xFF64748B),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isDark ? AppTheme.darkTextSecondary : const Color(0xFF64748B),
      ),
    );
  }

  Widget _buildRecentlyUsedRow(bool isDark) {
    final recent = CategoryHierarchyData.recentlyUsedExpense.first;
    return GestureDetector(
      onTap: () => _onCategorySelected(_activeTab, recent.name),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: recent.color,
              shape: BoxShape.circle,
            ),
            child: Icon(recent.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            recent.name,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }
}

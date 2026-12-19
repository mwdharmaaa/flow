part of 'add_transaction_dialog.dart';

extension AddTransactionDialogStateMethodsPart3 on _AddTransactionDialogState {
  Widget _buildTabItem(TransactionType type, String label, bool isDark) {
    final isSelected = _type == type;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _type = type;
            _selectedCategory = _getDefaultCategory(type);
          });
        },
        borderRadius: AppTheme.borderRadius(isDark, 20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? const Color(0xFF1E293B) : Colors.white)
                : Colors.transparent,
            borderRadius: AppTheme.borderRadius(isDark, 20),
            boxShadow: isSelected && !isDark
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? (isDark ? Colors.white : const Color(0xFF0F172A))
                  : (isDark ? AppTheme.darkTextSecondary : const Color(0xFF64748B)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(bool isDark) {
    final hasWallet = _selectedAccountId != null && _selectedAccountId!.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _saveAndAddAnother,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(isDark, 24)),
                side: BorderSide(
                  color: isDark ? AppTheme.darkBorderSubtle : const Color(0xFFCBD5E1),
                ),
                backgroundColor: isDark ? AppTheme.darkBgElevated : Colors.white,
              ),
              child: Text(
                'Add another',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppTheme.darkTextPrimary : const Color(0xFF334155),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: AppTheme.borderRadius(isDark, 24)),
                backgroundColor: const Color(0xFF1D61E0),
                elevation: 0,
              ),
              child: Text(
                hasWallet ? 'Save' : 'Choose wallet',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

part of 'voice_assistant_modal.dart';

extension VoiceAssistantModalStateMethodsPart4 on _VoiceAssistantModalState {
  Widget _buildCommandCard(bool isDark) {
    final isRestore = _detectedCommand.type == VoiceCommandType.restoreHistory;
    final isDeleteAll = _detectedCommand.type == VoiceCommandType.deleteAllHistory;
    final isAddBudget = _detectedCommand.type == VoiceCommandType.addOrUpdateBudget;
    final totalHistoryCount = widget.state.transactions.length;
    final restorableCount = widget.state.restorableCount;

    List<TransactionModel> matchingTxs = [];
    if (!isDeleteAll && !isRestore && !isAddBudget && _detectedCommand.targetDate != null) {
      final tDate = _detectedCommand.targetDate!;
      matchingTxs = widget.state.transactions
          .where((tx) =>
              tx.date.year == tDate.year &&
              tx.date.month == tDate.month &&
              tx.date.day == tDate.day)
          .toList();
    }

    final int targetCount = isAddBudget
        ? ((_detectedCommand.targetAmount ?? 0) > 0 ? 1 : 0)
        : (isRestore
            ? restorableCount
            : (isDeleteAll ? totalHistoryCount : matchingTxs.length));

    final actionColor = isAddBudget
        ? AppTheme.primary
        : (isRestore ? AppTheme.income : AppTheme.expense);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkBgElevated : Colors.white,
        borderRadius: AppTheme.borderRadius(isDark, 16),
        border: Border.all(
          color: actionColor.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: actionColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isAddBudget
                      ? Icons.account_balance_wallet_rounded
                      : (isRestore ? Icons.restore_rounded : Icons.delete_sweep_rounded),
                  color: actionColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Perintah Suara Terdeteksi',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: actionColor,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _detectedCommand.description,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            isAddBudget
                ? 'Menambahkan alokasi budget sebesar ${CurrencyFormatter.format(_detectedCommand.targetAmount ?? 0, currency: widget.state.currency)} untuk ${_detectedCommand.targetWallet != null ? 'wallet ${_detectedCommand.targetWallet}' : 'kategori ${_detectedCommand.targetCategory}'}.'
                : (isRestore
                    ? (restorableCount > 0
                        ? 'Terdapat $restorableCount transaksi yang dapat dipulihkan. Transaksi akan dikembalikan dan saldo akun akan diselaraskan kembali.'
                        : 'Tidak ada riwayat transaksi yang dapat dipulihkan.')
                    : (isDeleteAll
                        ? (totalHistoryCount > 0
                            ? 'Terdapat $totalHistoryCount transaksi yang tersimpan. Menghapus histori akan menyelaraskan kembali saldo akun Anda.'
                            : 'Tidak ada riwayat transaksi yang tersimpan.')
                        : (matchingTxs.isNotEmpty
                            ? 'Ditemukan ${matchingTxs.length} transaksi pada tanggal tersebut.'
                            : 'Tidak ada transaksi yang tercatat pada tanggal tersebut.'))),
            style: TextStyle(
              fontSize: 12,
              color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
              height: 1.4,
            ),
          ),
          if (matchingTxs.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              constraints: const BoxConstraints(maxHeight: 120),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: matchingTxs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 6),
                itemBuilder: (context, idx) {
                  final tx = matchingTxs[idx];
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDark ? AppTheme.darkBgBase : AppTheme.background,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          tx.note.isNotEmpty ? tx.note : tx.category,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppTheme.darkTextPrimary : AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          CurrencyFormatter.format(tx.amount, currency: widget.state.currency),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: tx.type == TransactionType.income ? AppTheme.income : AppTheme.expense,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _detectedCommand = VoiceCommandResult.notACommand;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    side: BorderSide(
                      color: isDark ? AppTheme.darkBorderSubtle : AppTheme.border,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(
                    'Batal',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppTheme.darkTextSecondary : AppTheme.subtle,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: targetCount > 0
                      ? () {
                          if (isAddBudget) {
                            _executeAddBudget();
                          } else if (isRestore) {
                            _executeRestore();
                          } else if (isDeleteAll) {
                            _executeDeleteAll();
                          } else {
                            _executeDeleteByDate(_detectedCommand.targetDate!);
                          }
                        }
                      : null,
                  icon: Icon(
                    isAddBudget
                        ? Icons.add_task_rounded
                        : (isRestore ? Icons.restore_rounded : Icons.delete_outline),
                    size: 18,
                    color: Colors.white,
                  ),
                  label: Text(
                    targetCount > 0
                        ? (isAddBudget
                            ? 'Konfirmasi Tambah Budget'
                            : (isRestore ? 'Konfirmasi Pulihkan ($targetCount)' : 'Konfirmasi Hapus ($targetCount)'))
                        : 'Tidak Ada Data',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: actionColor,
                    disabledBackgroundColor: actionColor.withValues(alpha: 0.4),
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

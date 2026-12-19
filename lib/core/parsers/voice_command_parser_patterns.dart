part of 'voice_command_parser.dart';

const Map<String, int> _monthMap = {
  'januari': 1, 'jan': 1, 'january': 1,
  'februari': 2, 'feb': 2, 'february': 2,
  'maret': 3, 'mar': 3, 'march': 3,
  'april': 4, 'apr': 4,
  'mei': 5, 'may': 5,
  'juni': 6, 'jun': 6, 'june': 6,
  'juli': 7, 'jul': 7, 'july': 7,
  'agustus': 8, 'agu': 8, 'agt': 8, 'august': 8, 'aug': 8,
  'september': 9, 'sep': 9, 'sept': 9,
  'oktober': 10, 'okt': 10, 'october': 10, 'oct': 10,
  'november': 11, 'nov': 11,
  'desember': 12, 'des': 12, 'december': 12, 'dec': 12,
};

final RegExp _restorePattern = RegExp(
  r'\b(?:balikin|kembalikan|pulihkan|restore|undo|batalkan)\s+(?:semua\s+|seluruh\s+)?(?:history|histori|riwayat|transaksi|catatan|data|penghapusan|hapus)(?:\s+saya)?\b|\b(?:undo|restore)\b',
  caseSensitive: false,
);

final RegExp _budgetCommandPattern = RegExp(
  r'\b(?:tambah|tambahin|atur|set|pasang|bikin|buat)\s+(?:budget|anggaran)\b|\b(?:budget|anggaran)\s+(?:baru\s+|tambah\s+)?\b',
  caseSensitive: false,
);

final RegExp _deleteAllPattern = RegExp(
  r'\b(?:hapus|hilangkan|bersihkan|reset|delete|clear)\s+(?:semua|seluruh|total)\s+(?:history|histori|riwayat|transaksi|catatan)(?:\s+saya)?\b|\b(?:hapus|hilangkan|bersihkan|reset|delete|clear)\s+(?:history|histori|riwayat|transaksi)\s+(?:semua|seluruh|total)\b|\b(?:reset|bersihkan)\s+(?:history|histori|riwayat|transaksi)\b',
  caseSensitive: false,
);

final RegExp _deletePrefixPattern = RegExp(
  r'\b(?:hapus|hilangkan|bersihkan|delete|clear)\s+(?:history|histori|riwayat|transaksi)\b',
  caseSensitive: false,
);

final RegExp _explicitDatePattern = RegExp(
  r'(?:tanggal|tgl)\s+(\d{1,2})(?:\s+([a-zA-Z]+))?(?:\s+(\d{4}))?',
  caseSensitive: false,
);

final RegExp _formattedDatePattern = RegExp(
  r'(\d{1,2})[-/](\d{1,2})(?:[-/](\d{2,4}))?',
);

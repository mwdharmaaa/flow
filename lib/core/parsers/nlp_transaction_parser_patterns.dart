part of 'nlp_transaction_parser.dart';

final RegExp _walletPrepositionPattern = RegExp(
  r'\b(?:di|ke|pakai|pake|lewat|masuk\s+ke|masukin\s+ke)\s+(?:wallet\s+|dompet\s+|rekening\s+|akun\s+)?(cash|tunai|dompet|kantong|gopay|go-pay|go\s+pay|jago|bca|mandiri|dana|ovo|shopeepay|spay|bri|bni|seabank|jenius|bsi|cimb)\b|\b(?:wallet|dompet)\s+([a-zA-Z0-9]+)\b',
  caseSensitive: false,
);

final RegExp _leadingPronounPattern = RegExp(
  r'^(?:aku|saya|kita|gue|gua)\s+',
  caseSensitive: false,
);

final RegExp _amountPattern = RegExp(
  r'(?:rp\.?\s*)?(\d+(?:[.,]\d+)?)\s*(k|rb|ribu|jt|juta|m|mio|million)?\b',
  caseSensitive: false,
);

final RegExp _conjunctionSplitter = RegExp(
  r'(?:,|\b(?:dan\s+juga|dan|sama|serta|lalu|terus|kemudian|tambah|plus|juga|&)\b|\n|;)',
  caseSensitive: false,
);

final RegExp _leadingConjunctionPattern = RegExp(
  r'^(?:dan\s+juga|dan|sama|serta|lalu|terus|kemudian|juga|tambah|plus|&|\+|-)\s+',
  caseSensitive: false,
);

final RegExp _leadingActionVerbPattern = RegExp(
  r'^(?:beli|membeli|pesan|memesan|order|ngorder|bayar|membayar|jajan|buat|untuk|ambil|ngambil|tambahin\s+ke|tambah\s+ke|masuk\s+ke)\s+',
  caseSensitive: false,
);

final RegExp _incomePattern = RegExp(
  r'\b(?:nemu\s+(?:duit|uang|rejeki|rezeki)(?:\s+di\s+jalan)?|menemukan\s+uang|uang\s+di\s+jalan|duit\s+di\s+jalan|rejeki\s+nomplok|uang\s+kaget|dapet\s+(?:duit|uang|rejeki|rezeki)|dapat\s+(?:duit|uang|rejeki|rezeki)|dikasi\s+(?:duit|uang)|dikasih\s+(?:duit|uang)|dikasi|dikasih|diberi\s+(?:uang|duit)|diberikan\s+(?:uang|duit)|amplop(?:an)?|salam\s+tempel|uang\s+saku|duit\s+saku|uang\s+jajan|duit\s+jajan|uang\s+tip|dapat\s+tip|dapet\s+tip|tambahin\s+(?:ke\s+)?saldo|tambah\s+(?:ke\s+)?saldo|isi\s+(?:ke\s+)?saldo|top\s*up|masuk\s+(?:ke\s+)?saldo|saldo\s+masuk|uang\s+masuk|duit\s+masuk|pemasukan|income|gaji|salary|upah|honor|bonus|thr|cuan|komisi|cashback|reimburse(?:ment)?|angpao|transferan(?:\s+masuk)?|terima\s+(?:transfer|uang)|dapet\s+transfer|dapat\s+transfer|hasil\s+jualan|laku|dividen|profit|refund)\b',
  caseSensitive: false,
);

final RegExp _attachedMatchaNumberPattern = RegExp(
  r'\b(?:maca|macha|macca|matca|matsa|matsya|masha|masya|marsha|macah|matchah|matja|mecha|matcha)(?=\d)',
  caseSensitive: false,
);

final RegExp _matchFollowedByAmount = RegExp(
  r'\bmatch\s+(?=\d|k\b|rb\b|ribu\b|jt\b|juta\b)',
  caseSensitive: false,
);

final RegExp _matchaPhoneticPattern = RegExp(
  r'\b(?:maca|macha|macca|matca|matsa|matsya|masha|masya|marsha|macah|matchah|matja|mecha|mat\s*cha|mat\s*ca|match\s*a)\b',
  caseSensitive: false,
);

final RegExp _esTehPhoneticPattern = RegExp(
  r'\b(?:es\s+teh|es\s+te|es\s+tea|ice\s+tea)\b',
  caseSensitive: false,
);

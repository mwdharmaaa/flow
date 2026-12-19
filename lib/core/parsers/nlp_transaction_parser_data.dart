part of 'nlp_transaction_parser.dart';

const Map<String, List<String>> _categoryKeywords = {
  'Food': [
    'coffee', 'kopi', 'makan', 'lunch', 'dinner', 'sarapan', 'nasi',
    'ayam', 'mie', 'snack', 'jajan', 'burger', 'pizza', 'minum',
    'minuman', 'minuman manis', 'air mineral', 'aqua', 'teh manis',
    'kopi susu', 'tea', 'teh', 'esteh', 'es teh', 'matcha', 'maca', 'macha',
    'mat cha', 'mat ca', 'macca', 'matca', 'matsa', 'matsya',
    'masha', 'masya', 'marsha', 'macah', 'matchah', 'greentea',
    'green tea', 'jus', 'juice', 'boba', 'food', 'resto',
    'cafe', 'kafe', 'roti', 'bakso', 'sate', 'soto', 'martabak',
    'eskrim', 'icecream', 'ice cream', 'kue', 'gorengan', 'latte',
    'cappuccino', 'espresso', 'donat', 'donut'
  ],
  'Transport': [
    'grab', 'gojek', 'ojol', 'bensin', 'bbm', 'pertalite', 'pertamax',
    'tol', 'parkir', 'kereta', 'bus', 'mrt', 'tije', 'taxi', 'transport',
    'commuter', 'solar', 'shell', 'angkot', 'maxim'
  ],
  'Shopping': [
    'belanja', 'baju', 'celana', 'sepatu', 'kaos', 'shopee', 'tokped',
    'tokopedia', 'lazada', 'mall', 'shopping', 'skincare', 'makeup',
    'tas', 'jaket', 'supermarket', 'indomaret', 'alfamart'
  ],
  'Bills': [
    'listrik', 'pln', 'air', 'pdam', 'wifi', 'indihome', 'biznet',
    'pulsa', 'kuota', 'tagihan', 'bill', 'iuran', 'bpjs', 'sewa',
    'kontrakan', 'kos', 'pajak', 'ipl', 'token'
  ],
  'Entertainment': [
    'netflix', 'spotify', 'youtube', 'game', 'steam', 'bioskop',
    'nonton', 'film', 'cinema', 'xxi', 'hiburan', 'liburan', 'ticket', 'tiket'
  ],
  'Health': [
    'obat', 'dokter', 'apotek', 'vitamin', 'rs', 'klinik', 'sehat',
    'health', 'medical', 'gym', 'fitness', 'masker'
  ],
  'Education': [
    'buku', 'kursus', 'sekolah', 'kuliah', 'udemy', 'course', 'les',
    'education', 'seminar', 'training'
  ],
  'Salary': [
    'gaji', 'salary', 'upah', 'honor', 'gajian'
  ],
  'Bonus': [
    'bonus', 'thr', 'tip', 'cuan', 'cashback', 'reimburse', 'reward', 'komisi',
    'uang tip', 'uang rokok', 'undian', 'giveaway'
  ],
  'Gifts Received': [
    'dikasi', 'dikasih', 'hadiah', 'uang jajan', 'duit jajan', 'angpao',
    'pemberian', 'diberi', 'diberikan', 'amplop', 'salam tempel', 'uang saku',
    'duit saku'
  ],
  'Sales': [
    'jualan', 'hasil jualan', 'laku', 'omset', 'omzet', 'penjualan'
  ],
  'Business': [
    'bisnis', 'business', 'proyek', 'freelance', 'klien'
  ],
  'Investment': [
    'dividen', 'profit', 'crypto', 'saham', 'reksadana', 'bunga bank'
  ],
  'Income': [
    'nemu duit', 'nemu uang', 'menemukan uang', 'nemu rejeki', 'nemu rezeki',
    'rejeki nomplok', 'uang kaget', 'dapat rejeki', 'dapet rejeki',
    'dapat rezeki', 'dapet rezeki', 'nemu', 'dapet duit', 'dapat duit',
    'dapet uang', 'dapat uang', 'pemasukan', 'income', 'tambahin ke saldo',
    'tambah ke saldo', 'tambah saldo', 'tambahin saldo', 'isi saldo',
    'top up', 'masuk saldo', 'masuk ke saldo', 'saldo masuk', 'uang masuk',
    'duit masuk', 'transferan masuk', 'terima transfer', 'terima uang',
    'dapat transferan', 'dapet transferan', 'dapat kiriman', 'dapet kiriman',
    'refund'
  ],
};

const Set<String> _incomeCategories = {
  'Salary',
  'Bonus',
  'Gifts Received',
  'Sales',
  'Business',
  'Investment',
  'Income',
};

const Map<String, String> _knownWallets = {
  'cash': 'Cash',
  'tunai': 'Cash',
  'dompet': 'Cash',
  'kantong': 'Cash',
  'gopay': 'GoPay',
  'go-pay': 'GoPay',
  'go pay': 'GoPay',
  'jago': 'Jago',
  'bank jago': 'Jago',
  'bca': 'BCA',
  'mandiri': 'Mandiri',
  'dana': 'DANA',
  'ovo': 'OVO',
  'shopeepay': 'ShopeePay',
  'spay': 'ShopeePay',
  'bri': 'BRI',
  'bni': 'BNI',
  'seabank': 'SeaBank',
  'jenius': 'Jenius',
  'bsi': 'BSI',
  'cimb': 'CIMB',
};

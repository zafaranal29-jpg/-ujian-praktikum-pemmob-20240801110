/// Model data pengeluaran (Expense) sesuai ketentuan Paket 2.
class Expense {
  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.isSample = false,
    this.sourceTitle,
  });

  final int id;
  final String title;
  final int amount;
  final double latitude;
  final double longitude;

  /// Penanda bahwa data berasal dari API contoh (nominal disimulasikan).
  final bool isSample;

  /// Judul asli dari REST API (jsonplaceholder mengembalikan teks Latin),
  /// disimpan agar bukti data API tetap terlihat di halaman detail.
  final String? sourceTitle;

  /// Konversi JSON -> Expense.
  ///
  /// Endpoint jsonplaceholder tidak menyediakan nominal, sehingga bila field
  /// `amount` tidak ada dipakai simulasi `id * 10000`. Koordinat default 0.0.
  factory Expense.fromJson(Map<String, dynamic> json) {
    final id = _toInt(json['id']);
    return Expense(
      id: id,
      title: (json['title'] as String?)?.trim() ?? '',
      amount: json['amount'] == null ? id * 10000 : _toInt(json['amount']),
      latitude: _toDouble(json['latitude']),
      longitude: _toDouble(json['longitude']),
      isSample: json['isSample'] == true,
      sourceTitle: (json['sourceTitle'] as String?)?.trim(),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'amount': amount,
        'latitude': latitude,
        'longitude': longitude,
        'isSample': isSample,
        if (sourceTitle != null) 'sourceTitle': sourceTitle,
      };

  Expense copyWith({
    int? id,
    String? title,
    int? amount,
    double? latitude,
    double? longitude,
    bool? isSample,
    String? sourceTitle,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isSample: isSample ?? this.isSample,
      sourceTitle: sourceTitle ?? this.sourceTitle,
    );
  }

  bool get hasLocation => latitude != 0.0 || longitude != 0.0;

  static int _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _toDouble(Object? value) {
    if (value is double) return value;
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  @override
  String toString() => 'Expense(id: $id, title: $title, amount: $amount)';
}

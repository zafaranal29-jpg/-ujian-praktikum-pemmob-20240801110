/// Stub untuk platform web: file lokal tidak tersedia sehingga data
/// hanya disimpan di memori selama sesi aplikasi.
class JsonFileStore {
  const JsonFileStore({this.fileName = 'expenses.json'});

  final String fileName;

  Future<String?> read() async => null;

  Future<void> write(String content) async {}
}

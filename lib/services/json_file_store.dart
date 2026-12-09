/// Penyimpanan JSON lokal (`expenses.json`).
///
/// Implementasi dipilih saat compile:
/// - Android / iOS / Desktop (dart:io) -> file di Application Documents
///   memakai package `path_provider`.
/// - Web -> stub (data hanya bertahan selama sesi, lihat README).
library;

export 'json_file_store_stub.dart'
    if (dart.library.io) 'json_file_store_io.dart';

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_key_value_file_storage/flutter_key_value_file_storage.dart';
import 'package:flutter_test/flutter_test.dart';

class _TempDocumentsFileStorage extends DocumentsFileStorage {
  final Directory directory;

  _TempDocumentsFileStorage(this.directory);

  @override
  Future<String> get documentsPath async => directory.path;
}

void main() {
  group('Test the DocumentsFileStorage', () {
    late Directory directory;
    late DocumentsFileStorage fileStorage;

    setUp(() async {
      directory =
          await Directory.systemTemp.createTemp('documents_file_storage');
      fileStorage = _TempDocumentsFileStorage(directory);
    });

    tearDown(() => directory.delete(recursive: true));

    test('Read a written file', () async {
      final content = Uint8List.fromList([1, 2, 3]);

      await fileStorage.write('file', content);

      expect(await fileStorage.read('file'), content);
    });

    test('Read a file that does not exist', () async {
      expect(await fileStorage.read('missing'), isNull);
    });
  });
}

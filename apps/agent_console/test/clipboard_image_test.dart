import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:tongyu_agent_console/src/util/clipboard_image.dart';

Uint8List _bytes(List<int> values) => Uint8List.fromList(values);

void main() {
  group('imageTypeFromBytes', () {
    test('recognises every image type the upload API accepts', () {
      expect(
        imageTypeFromBytes(_bytes([
          0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, //
          0x00,
        ])),
        'image/png',
      );
      expect(imageTypeFromBytes(_bytes([0xFF, 0xD8, 0xFF, 0x00])),
          'image/jpeg');
      expect(
          imageTypeFromBytes(_bytes([
            0x47,
            0x49,
            0x46,
            0x38,
            0x39,
            0x61,
          ])),
          'image/gif');
      expect(imageTypeFromBytes(_bytes([0x42, 0x4D, 0x00, 0x00])),
          'image/bmp');
      expect(
        imageTypeFromBytes(_bytes([
          0x52,
          0x49,
          0x46,
          0x46,
          0x00,
          0x00,
          0x00,
          0x00,
          0x57,
          0x45,
          0x42,
          0x50,
        ])),
        'image/webp',
      );
    });

    test('rejects truncated, unknown and empty payloads', () {
      expect(imageTypeFromBytes(_bytes([])), isNull);
      expect(imageTypeFromBytes(_bytes([0x89, 0x50])), isNull);
      expect(imageTypeFromBytes(_bytes([0x00, 0x01, 0x02, 0x03])), isNull);
      // RIFF alone is not enough — the WEBP marker has to be there too.
      expect(
          imageTypeFromBytes(
              _bytes([0x52, 0x49, 0x46, 0x46, 0, 0, 0, 0, 0, 0, 0, 0])),
          isNull);
    });
  });

  group('normalizedClipboardImage', () {
    test('passes a PNG through untouched', () async {
      final bytes = _bytes([
        0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, //
        0x01, 0x02,
      ]);
      final image = await normalizedClipboardImage(bytes);
      expect(image, isNotNull);
      expect(image!.bytes, same(bytes));
      expect(image.contentType, 'image/png');
      expect(image.extension, 'png');
    });

    test('pairs JPEG with a .jpg name', () async {
      final image = await normalizedClipboardImage(
          _bytes([0xFF, 0xD8, 0xFF, 0x00, 0x01]));
      expect(image?.contentType, 'image/jpeg');
      expect(image?.extension, 'jpg');
    });

    test('never labels unknown bytes as an image', () async {
      expect(await normalizedClipboardImage(_bytes([1, 2, 3, 4])), isNull);
    });
  });
}

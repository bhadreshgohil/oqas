import 'package:flutter/foundation.dart';

/// An image chosen by the user, held in memory.
@immutable
class PickedImage {
  const PickedImage({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;

  /// Whether the content, not just the file name, is JPG, PNG or WEBP.
  bool get isSupported =>
      _has(const [0xFF, 0xD8, 0xFF]) ||
      _has(const [0x89, 0x50, 0x4E, 0x47]) ||
      (_has('RIFF'.codeUnits) && _has('WEBP'.codeUnits, at: 8));

  bool _has(List<int> signature, {int at = 0}) =>
      bytes.length >= at + signature.length &&
      listEquals(bytes.sublist(at, at + signature.length), signature);
}

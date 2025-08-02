import 'dart:typed_data';

import 'package:lua_dardo/src/binchunk/binary_chunk.dart';
import 'package:lua_dardo/src/binchunk/buffer.dart';
import 'package:test/test.dart';

void main() {
  test("write and read string", () {
    ByteDataWriter writer = ByteDataWriter();
    BinaryChunk.writeLuaString(writer, "hello");
    Uint8List bytes = writer.toBytes();
    ByteDataReader reader = ByteDataReader(endian: Endian.little)..add(bytes);
    expect(BinaryChunk.getLuaString(reader), "hello");
  });
}

import 'dart:convert';
import 'dart:typed_data';

/// The head of an HTTP response: names in lower case, repeats kept.
class HttpHead {
  const HttpHead(this.status, this.headers);

  final int status;
  final Map<String, List<String>> headers;

  String? operator [](String name) => headers[name]?.join(', ');
  bool get redirects => status >= 300 && status < 400 && status != 304;
}

/// Gathers what a socket delivers until the head of the answer is whole.
class HeadReader {
  final _bytes = BytesBuilder();
  static const _limit = 256 * 1024;

  /// The head, once it is all here. Interim answers (100, 103) are skipped.
  /// Throws a [FormatException] on something that is not HTTP.
  HttpHead? add(List<int> data) {
    _bytes.add(data);
    while (true) {
      final all = _bytes.toBytes();
      final end = _headEnd(all);
      if (end < 0) {
        if (all.length > _limit) throw const FormatException('Head too long');
        return null;
      }
      final head = parseHead(latin1.decode(all.sublist(0, end)));
      if (head.status >= 200 || head.status == 101) return head;
      _bytes
        ..clear()
        ..add(all.sublist(end));
    }
  }

  static int _headEnd(Uint8List b) {
    for (var i = 0; i + 1 < b.length; i++) {
      if (b[i] != 10) continue;
      if (b[i + 1] == 10) return i + 2;
      if (b[i + 1] == 13 && i + 2 < b.length && b[i + 2] == 10) return i + 3;
    }
    return -1;
  }
}

HttpHead parseHead(String text) {
  final lines = const LineSplitter().convert(text);
  final status = lines.isEmpty
      ? null
      : RegExp(r'^HTTP/\d(?:\.\d)? (\d{3})').firstMatch(lines.first);
  if (status == null) throw const FormatException('Not an HTTP answer');
  final headers = <String, List<String>>{};
  for (final line in lines.skip(1)) {
    final colon = line.indexOf(':');
    if (colon <= 0) continue;
    headers
        .putIfAbsent(line.substring(0, colon).trim().toLowerCase(), () => [])
        .add(line.substring(colon + 1).trim());
  }
  return HttpHead(int.parse(status[1]!), headers);
}

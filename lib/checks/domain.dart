/// Turns whatever was typed or pasted (a name, a link, an e-mail address)
/// into the host name to check, or null when there is none in it.
String? parseDomain(String input) {
  var s = input.trim().toLowerCase();
  s = s.replaceFirst(RegExp(r'^[a-z][a-z0-9+.-]*://'), '');
  s = s.split(RegExp(r'[/?#\s]')).first;
  s = s.split('@').last;
  s = s.replaceFirst(RegExp(r':\d*$'), '');
  s = s.replaceFirst(RegExp(r'\.+$'), '');
  if (s.isEmpty) return null;

  final labels = s.split('.');
  if (labels.length < 2) return null;
  final ascii = <String>[];
  for (final label in labels) {
    if (label.isEmpty) return null;
    final a = label.runes.every((r) => r < 128)
        ? label
        : 'xn--${punycode(label)}';
    if (a.length > 63 || !_label.hasMatch(a)) return null;
    ascii.add(a);
  }
  // A top level domain is never all digits, so this also turns down IPs.
  if (RegExp(r'^\d+$').hasMatch(ascii.last)) return null;
  final host = ascii.join('.');
  return host.length > 253 ? null : host;
}

final _label = RegExp(r'^[a-z0-9_]([a-z0-9_-]*[a-z0-9_])?$');

/// The name the way people write it: `xn--rvztr-...` back with its accents.
String displayDomain(String host) => host
    .split('.')
    .map((l) => l.startsWith('xn--') ? unpunycode(l.substring(4)) ?? l : l)
    .join('.');

/// The name mail is sent from: `www.` is only for the web.
String mailDomain(String host) =>
    host.startsWith('www.') && host.split('.').length > 2
    ? host.substring(4)
    : host;

/// The name itself, then each parent down to two labels: records such as
/// DMARC, CAA and NS are looked up this way.
List<String> withParents(String host) {
  final labels = host.split('.');
  return [
    for (var i = 0; i <= labels.length - 2; i++) labels.sublist(i).join('.'),
  ];
}

// RFC 3492, with the parameters it gives for host names.
const _base = 36, _tMin = 1, _tMax = 26, _skew = 38, _damp = 700;

int _adapt(int delta, int points, bool first) {
  var d = first ? delta ~/ _damp : delta ~/ 2;
  d += d ~/ points;
  var k = 0;
  while (d > ((_base - _tMin) * _tMax) ~/ 2) {
    d ~/= _base - _tMin;
    k += _base;
  }
  return k + ((_base - _tMin + 1) * d) ~/ (d + _skew);
}

int _threshold(int k, int bias) => (k - bias).clamp(_tMin, _tMax);

String punycode(String label) {
  final input = label.runes.toList();
  final out = StringBuffer(String.fromCharCodes(input.where((c) => c < 128)));
  final basic = out.length;
  if (basic > 0) out.write('-');
  var n = 128, delta = 0, bias = 72, handled = basic;
  while (handled < input.length) {
    final m = input.where((c) => c >= n).reduce((a, b) => a < b ? a : b);
    delta += (m - n) * (handled + 1);
    n = m;
    for (final c in input) {
      if (c < n) delta++;
      if (c != n) continue;
      var q = delta;
      for (var k = _base; ; k += _base) {
        final t = _threshold(k, bias);
        if (q < t) break;
        out.write(_digit(t + (q - t) % (_base - t)));
        q = (q - t) ~/ (_base - t);
      }
      out.write(_digit(q));
      bias = _adapt(delta, handled + 1, handled == basic);
      delta = 0;
      handled++;
    }
    delta++;
    n++;
  }
  return out.toString();
}

String _digit(int d) => String.fromCharCode(d < 26 ? 97 + d : 22 + d);

String? unpunycode(String code) {
  final split = code.lastIndexOf('-');
  final out = split > 0 ? code.substring(0, split).codeUnits.toList() : <int>[];
  var n = 128, i = 0, bias = 72;
  var at = split > 0 ? split + 1 : 0;
  while (at < code.length) {
    final old = i;
    var w = 1;
    for (var k = _base; ; k += _base) {
      if (at >= code.length) return null;
      final c = code.codeUnitAt(at++);
      final d = c >= 97 && c <= 122
          ? c - 97
          : c >= 48 && c <= 57
          ? c - 22
          : -1;
      if (d < 0) return null;
      i += d * w;
      final t = _threshold(k, bias);
      if (d < t) break;
      w *= _base - t;
    }
    bias = _adapt(i - old, out.length + 1, old == 0);
    n += i ~/ (out.length + 1);
    i %= out.length + 1;
    if (n > 0x10ffff) return null;
    out.insert(i++, n);
  }
  return String.fromCharCodes(out);
}

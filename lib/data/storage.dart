import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

typedef Json = Map<String, Object?>;

/// A JSON object kept between runs.
abstract class Store {
  Future<Json?> load();
  Future<void> save(Json json);
}

/// A file in the app's private support directory, replaced atomically so a
/// crash mid-write leaves the previous version intact.
class FileStore implements Store {
  FileStore(this.name, [this._directory]);

  final String name;
  Directory? _directory;

  Future<File> _file() async {
    final dir = _directory ??= await getApplicationSupportDirectory();
    return File('${dir.path}${Platform.pathSeparator}$name');
  }

  @override
  Future<Json?> load() async {
    final file = await _file();
    if (!await file.exists()) return null;
    try {
      return jsonDecode(await file.readAsString()) as Json;
    } on FormatException {
      // Set aside rather than written over, in case it can be mended.
      await file.rename('${file.path}.broken');
      return null;
    }
  }

  @override
  Future<void> save(Json json) async {
    final file = await _file();
    await file.parent.create(recursive: true);
    final temp = File('${file.path}.tmp');
    await temp.writeAsString(jsonEncode(json), flush: true);
    await temp.rename(file.path);
  }
}

/// For the demo and the tests.
class MemoryStore implements Store {
  MemoryStore([this.json]);
  Json? json;

  @override
  Future<Json?> load() async => json;

  @override
  Future<void> save(Json json) async => this.json = json;
}

/// The app writes the sites, the background check the log: two files, so
/// neither writes over what the other has just saved.
Store sitesStore() => FileStore('domaindeck.json');
Store logStore() => FileStore('monitor.json');

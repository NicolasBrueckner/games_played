import 'dart:convert';
import 'dart:io';

import 'package:games_played/helper/gamesdata.dart';
import 'package:material_ui/material_ui.dart';

import 'package:path_provider/path_provider.dart';

class ThemeController extends InheritedWidget {
  const ThemeController({
    super.key,
    required this.setTheme,
    required this.activeTheme,
    required this.colorScheme,
    required super.child,
  });

  final void Function(String) setTheme;
  final String activeTheme;
  final ColorScheme colorScheme;

  static ThemeController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ThemeController>()!;

  @override
  bool updateShouldNotify(ThemeController old) =>
      activeTheme != old.activeTheme || colorScheme != old.colorScheme;
}

Future<File> _appDataFile(String fileName) async {
  final docsDir = await getApplicationDocumentsDirectory();
  final appDir = Directory('${docsDir.path}/PokerPayoutCalculator');
  await appDir.create(recursive: true);
  return File('${appDir.path}/$fileName');
}

class GamesListUtility {
  static Future<File> _file() => _appDataFile('history.json');
  /*
  static Future<void> save(List<Gamesdata> sessions) async {
    final file = await _file();
    await file.writeAsString(
      jsonEncode(sessions.map((s) => s.toJSON()).toList()),
    );
  }
*/

  static Future<List<Gamesdata>> load() async {
    final file = await _file();
    if (!await file.exists()) return [];
    try {
      final data = jsonDecode(await file.readAsString()) as List<dynamic>;
      //return data.map((j) => Gamesdata.fromJSON(j)).toList();
      return List<Gamesdata>.empty();
    } catch (_) {
      return [];
    }
  }

  static Future<void> clear() async {
    List<Gamesdata> sessions = await load();
    sessions.clear();
    //save(sessions);
  }
}

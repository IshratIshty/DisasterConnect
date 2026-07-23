import 'package:hive_flutter/hive_flutter.dart';

class LocalDbService {
  static const String guideBoxName = 'offline_guides_box';


  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(guideBoxName);
  }


  static Future<void> saveData(String key, String value) async {
    var box = Hive.box(guideBoxName);
    await box.put(key, value);
  }


  static String? getData(String key) {
    var box = Hive.box(guideBoxName);
    return box.get(key);
  }
}
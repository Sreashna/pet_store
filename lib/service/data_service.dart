import 'dart:convert';

import 'package:flutter/services.dart';

class DataService {
  Future<Map<String, dynamic>> loadJson() async {
    final raw = await rootBundle.loadString('assets/data/dummy_data.json');
    return json.decode(raw) as Map<String, dynamic>;
  }
}
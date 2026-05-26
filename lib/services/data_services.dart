import 'package:http/http.dart' as http;

import 'package:latihan4/dto/datas.dart';
import 'dart:convert';

import 'package:latihan4/endpoints/endpoints.dart';

class DataServices {
  static Future<List<Datas>> fetchDatas() async {
    final response = await http.get(Uri.parse(Endpoints.datas));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data['datas'] as List<dynamic>)
          .map((item) => Datas.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load datas');
    }
  }
}

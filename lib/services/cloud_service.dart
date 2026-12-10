import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/cloud_user.dart';

Future<List<CloudUser>> fetchCloudUsers() async {
  final response = await http
      .get(Uri.parse('https://jsonplaceholder.typicode.com/users'))
      .timeout(const Duration(seconds: 10));

  debugPrint('statusCode: ${response.statusCode}');

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);
    return data
        .map((user) => CloudUser.fromJson(user as Map<String, dynamic>))
        .toList();
  }
  throw Exception('Error del servicio (código ${response.statusCode})');
}

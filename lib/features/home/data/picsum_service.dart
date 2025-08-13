import 'dart:convert';
import 'package:http/http.dart' as http;

class PicsumService {
  static const _base = 'https://picsum.photos/v2';

  Future<List<Map<String, dynamic>>> fetchList({int limit = 10}) async {
    final uri = Uri.parse('$_base/list?limit=$limit');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final list = (data as List).cast<Map<String, dynamic>>();
      return list;
    }
    throw Exception('Failed to load images (${res.statusCode})');
  }
}

import '../models/picsum_image.dart';
import 'picsum_service.dart';

class PicsumRepository {
  final PicsumService _service;
  PicsumRepository(this._service);

  Future<List<PicsumImage>> getImages({int limit = 10}) async {
    final raw = await _service.fetchList(limit: limit);
    return raw.map((e) => PicsumImage.fromJson(e)).toList(growable: false);
  }
}

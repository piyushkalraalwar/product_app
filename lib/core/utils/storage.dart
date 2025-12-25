import 'package:get_storage/get_storage.dart';

class FavouriteStorage {
  final _box = GetStorage();
  final String _key = 'favourites';

  List<int> getFavourites() {
    return (_box.read<List>(_key) ?? []).cast<int>();
  }

  void saveFavourites(List<int> ids) {
    _box.write(_key, ids);
  }

  bool isFavourite(int id) {
    return getFavourites().contains(id);
  }
}

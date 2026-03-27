import 'package:supabase_flutter/supabase_flutter.dart';

class FavoritesTable {
  final Supabase supabase = Supabase.instance;

  Future<void> addFavorite(String user_id, dynamic docs) async {
    try {
      await supabase.client.from('favorite').insert({
        'id_user': user_id,
        'id_movie': docs['id'],
      });
    } catch (e) {
      return;
    }
  }

  Future<void> removeFavorite(String user_id, String movie_id) async {
    try {
      await supabase.client
          .from('favorite')
          .delete()
          .eq('id_user', user_id)
          .eq('id_movie', int.parse(movie_id));
    } catch (e) {}
  }
}

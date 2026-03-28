import 'package:supabase_flutter/supabase_flutter.dart';

class Favorite_Table {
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

  Future<void> delFavorite(String user_id, int movie_id) async {
    try {
      await supabase.client.from('favorite').delete().match({
        'id_user': user_id,
        'id_movie': movie_id,
      });
    } catch (e) {
      return;
    }
  }
}

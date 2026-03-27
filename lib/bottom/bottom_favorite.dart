import 'package:eclipse_app/bottom/search/movie_info.dart';
import 'package:eclipse_app/database/favorites/favotire_table.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BottomFavoritePage extends StatefulWidget {
  const BottomFavoritePage({super.key});

  @override
  State<BottomFavoritePage> createState() => _BottomFavoritePageState();
}

class _BottomFavoritePageState extends State<BottomFavoritePage> {
  final String user_id = Supabase.instance.client.auth.currentUser!.id;
  FavoritesTable favoritesTable = FavoritesTable();

  Future<void> _removeFromFavorite(String movieId) async {
    await favoritesTable.removeFavorite(user_id, movieId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: Supabase.instance.client
            .from('favorite')
            .stream(primaryKey: ['id'])
            .eq('id_user', user_id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(color: Colors.deepPurple),
            );
          }

          var favorites = snapshot.data;

          if (favorites!.isEmpty) {
            return Center(
              child: Text(
                'Избранное пусто',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              return StreamBuilder(
                stream: Supabase.instance.client
                    .from('movies')
                    .stream(primaryKey: ['id'])
                    .eq('id', favorites[index]['id_movie']),
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Colors.deepPurple,
                      ),
                    );
                  }
                  var movie = snapshot.data;

                  return ListTile(
                    title: Text(movie![0]['name']),
                    subtitle: Text(movie[0]['decsription'], maxLines: 2),
                    leading:
                        (movie[0]['image'] != null &&
                            movie[0]['image'].toString().isNotEmpty)
                        ? Image.network(
                            movie[0]['image'],
                            width: 60,
                            height: 90,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(Icons.movie, size: 40);
                            },
                          )
                        : Icon(Icons.movie, size: 40),
                    trailing: IconButton(
                      icon: Icon(Icons.bookmark, color: Colors.deepPurple),
                      onPressed: () {
                        _removeFromFavorite(movie[0]['id'].toString());
                        setState(() {});
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) => MovieInfoPage(docs: movie[0]),
                        ),
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:easy_stars/easy_stars.dart';
import 'package:eclipse_app/bottom/search/movie_info.dart';
import 'package:eclipse_app/database/favorites/favotire_table.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BottomFavoritePage extends StatefulWidget {
  const BottomFavoritePage({super.key});

  @override
  State<BottomFavoritePage> createState() => _BottomFavoritePageState();
}

class _BottomFavoritePageState extends State<BottomFavoritePage> {
  final String user_id = Supabase.instance.client.auth.currentUser!.id;
  Favorite_Table favorite_table = Favorite_Table();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: Supabase.instance.client
            .from('favorite')
            .stream(primaryKey: ['id'])
            .eq('id_user', user_id),
        builder: (context, snapshotFav) {
          if (!snapshotFav.hasData) {
            return Center(
              child: CircularProgressIndicator(color: Colors.deepPurple),
            );
          }

          var favorites = snapshotFav.data;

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
            itemBuilder: (context, indexFav) {
              return StreamBuilder(
                stream: Supabase.instance.client
                    .from('movies')
                    .stream(primaryKey: ['id'])
                    .eq('id', favorites[indexFav]['id_movie']),
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Colors.deepPurple,
                      ),
                    );
                  }
                  var movie = snapshot.data;

                  String name = movie![0]['name'];
                  String description = movie[0]['decsription'];
                  String imageUrl = movie[0]['image'] ?? '';
                  double stars = (movie[0]['stars'] ?? 0).toDouble();

                  return ListTile(
                    title: Column(
                      children: [
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text(name),
                        ),
                        EasyStarsRating(initialRating: stars),
                      ],
                    ),
                    subtitle: Text(description, maxLines: 3),
                    leading: imageUrl.isNotEmpty
                        ? Image.network(
                            imageUrl,
                            width: 60,
                            height: 90,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(Icons.movie, size: 40);
                            },
                          )
                        : Icon(Icons.movie, size: 40),
                    trailing: IconButton(
                      onPressed: () async {
                        await favorite_table.delFavorite(
                          user_id,
                          movie[0]['id'],
                        );
                        setState(() {});
                      },
                      icon: Icon(Icons.bookmark, color: Colors.deepPurple),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => MovieInfoPage(docs: movie[0]),
                      ),
                    ),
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

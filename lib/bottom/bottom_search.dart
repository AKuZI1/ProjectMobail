import 'package:easy_stars/easy_stars.dart';
import 'package:eclipse_app/bottom/search/movie_info.dart';
import 'package:eclipse_app/database/favorites/favotire_table.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BottomSearchPage extends StatefulWidget {
  const BottomSearchPage({super.key});

  @override
  State<BottomSearchPage> createState() => _BottomSearchPageState();
}

class _BottomSearchPageState extends State<BottomSearchPage> {
  TextEditingController searchController = TextEditingController();
  FavoritesTable favoritesTable = FavoritesTable();

  final String user_id = Supabase.instance.client.auth.currentUser!.id;

  List<int> Favs = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final response = await Supabase.instance.client
        .from('favorite')
        .select()
        .eq('id_user', user_id);
    if (response.isEmpty) return;
    for (var element in response) {
      Favs.add(element['id_movie']);
    }
  }

  Widget movieTile(BuildContext context, dynamic docs) {
    return ListTile(
      title: Column(
        children: [
          Text(docs['name']),
          EasyStarsRating(initialRating: docs['stars'].toDouble()),
        ],
      ),
      subtitle: Text(docs['decsription'], maxLines: 3),
      leading: Image.network(docs['image']),
      trailing: IconButton(
        onPressed: () async {
          await favoritesTable.addFavorite(user_id, docs);
          setState(() {
            _loadFavorites();
          });
        },
        icon: Icon(
          Icons.bookmark,
          color: Favs.contains(docs['id']) ? Colors.deepPurple : Colors.grey,
        ),
      ),
      onTap: () => Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => MovieInfoPage(docs: docs)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: searchController,
          decoration: InputDecoration(
            filled: true,
            hintText: 'Поиск',
            suffixIcon: IconButton(
              icon: Icon(Icons.search),
              onPressed: () {
                setState(() {});
              },
            ),
            fillColor: Colors.white10,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: Colors.white10),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(color: Colors.white10),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Expanded(
            child: StreamBuilder(
              stream: Supabase.instance.client
                  .from('movies')
                  .stream(primaryKey: ['id']),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(
                    child: CircularProgressIndicator(color: Colors.deepPurple),
                  );
                }
                var movie = snapshot.data;
                if (searchController.text.isNotEmpty) {
                  movie = movie!
                      .where(
                        (element) =>
                            element['name'.toLowerCase().contains(
                              searchController.text.toLowerCase(),
                            )],
                      )
                      .toList();
                }
                return ListView.builder(
                  itemCount: movie!.length,
                  itemBuilder: (context, index) {
                    return movieTile(context, movie![index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

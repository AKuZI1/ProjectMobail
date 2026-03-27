import 'package:easy_stars/easy_stars.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MovieInfoPage extends StatefulWidget {
  dynamic docs;
  MovieInfoPage({super.key, this.docs});

  @override
  State<MovieInfoPage> createState() => _MovieInfoPageState();
}

class _MovieInfoPageState extends State<MovieInfoPage> {
  late FlickManager flickManager;
  final String user_id = Supabase.instance.client.auth.currentUser!.id;
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkIfFavorite();

    String? url = widget.docs['url'];
    String safeUrl = (url != null && url.toString().isNotEmpty)
        ? url.toString() : '';

    flickManager = FlickManager(
      videoPlayerController: VideoPlayerController.networkUrl(
        Uri.parse(safeUrl),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkIfFavorite();
  }

  Future<void> _checkIfFavorite() async {
    try {
      final movieId = widget.docs['id']?.toString() ?? '';
      if (movieId.isEmpty) return;

      final response = await Supabase.instance.client
          .from('favorite')
          .select()
          .eq('user_id', user_id)
          .eq('movie_id', int.parse(movieId))
          .maybeSingle();

      if (mounted) {
        setState(() {
          isFavorite = response != null;
        });
      }
    } catch (e) {
      print('Ошибка проверки избранного: $e');
    }
  }

  Future<void> _toggleFavorite() async {
    try {
      final movieId = widget.docs['id']?.toString() ?? '';
      if (movieId.isEmpty) {
        print('Movie ID is empty');
        return;
      }

      if (isFavorite) {
        print('Удаляем фильм $movieId из избранного');
        final deleteResponse = await Supabase.instance.client
            .from('favorite')
            .delete()
            .eq('user_id', user_id)
            .eq('movie_id', int.parse(movieId));

        print('Результат удаления: $deleteResponse');

        if (mounted) {
          setState(() {
            isFavorite = false;
          });
        }
      } else {
        print('Добавляем фильм $movieId в избранное');
        final insertResponse = await Supabase.instance.client
            .from('favorite')
            .insert({
              'user_id': user_id,
              'movie_id': int.parse(movieId),
              'movie_name': widget.docs['name'],
              'added_at': DateTime.now().toIso8601String(),
            });

        print('Результат добавления: $insertResponse');

        if (mounted) {
          setState(() {
            isFavorite = true;
          });
        }
      }
    } catch (e) {
      print('Ошибка: $e');
    }
  }

  @override
  void dispose() {
    flickManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.docs['name'] ?? 'Фильм')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: FlickVideoPlayer(flickManager: flickManager),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    widget.docs['name'] ?? 'Без названия',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.35,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          const Color.fromRGBO(223, 213, 235, 100),
                        ),
                        foregroundColor: WidgetStatePropertyAll(
                          Color.fromARGB(156, 27, 12, 34),
                        ),
                      ),
                      onPressed: () async {},
                      child: Text("Смотреть"),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          IconButton(
                            onPressed: _toggleFavorite,
                            icon: Icon(
                              isFavorite
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              size: 32,
                              color: isFavorite ? Colors.yellow : Colors.grey,
                            ),
                          ),
                          Text('В избранное', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.08),
                      Column(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.visibility, size: 32),
                          ),
                          Text('Просмотрено', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.85,
                    child: Text(
                      widget.docs['decsription'],
                      maxLines: 4,
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    alignment: Alignment.centerRight,
                    width: MediaQuery.of(context).size.width * 0.85,
                    child: InkWell(
                      child: Text(
                        'Подробнее >',
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontSize: 14,
                        ),
                      ),
                      onTap: () async {
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return Container(
                              height: 600,
                              padding: EdgeInsets.all(16),
                              child: SingleChildScrollView(
                                child: Text(
                                  widget.docs['decsription'] ??
                                      'Описание отсутствует',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          double.parse(
                            widget.docs['stars'].toString(),
                          ).toString(),
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.08,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Общая оценка',
                              style: TextStyle(fontSize: 14),
                            ),
                            EasyStarsRating(
                              initialRating: double.parse(
                                widget.docs['stars'].toString(),
                              ),
                              filledColor: Colors.deepPurpleAccent,
                              starSize: 20,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

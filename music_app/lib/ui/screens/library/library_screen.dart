import 'package:flutter/material.dart';
import 'package:music_app/data/repositories/songs/song_repository.dart';
import 'package:music_app/model/song.dart';
import 'package:provider/provider.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<SongRepository> repositories = context.read<List<SongRepository>>();
    List<Song> songs = repositories.expand((repo) => repo.fetchSongs()).toList();

    return Scaffold(
      appBar: AppBar(title: Text("Library")),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) => Text(songs[index].title),
      ),
    );
  }
}

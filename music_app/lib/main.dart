import 'package:music_app/data/repositories/songs/song_repository.dart';
import 'package:music_app/data/repositories/songs/song_repository_mock.dart';
import 'package:music_app/data/repositories/songs/song_repository_remote.dart';
import 'package:music_app/main_common.dart';
import 'package:provider/provider.dart';

/// Configure provider dependencies for dev environment
List<Provider> get providersLocal {
  return [
    Provider<List<SongRepository>>(
      create: (context) => [
        SongRepositoryMock(),
        SongRepositoryRemote(),
      ],
    ),
  ];
}

void main() {
  mainCommon(providersLocal);
}

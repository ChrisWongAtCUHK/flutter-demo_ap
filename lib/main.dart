import 'package:flutter/material.dart';
import 'package:on_audio_query/on_audio_query.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: LocalMusicListScreen());
  }
}

class LocalMusicListScreen extends StatefulWidget {
  const LocalMusicListScreen({super.key});

  @override
  State<LocalMusicListScreen> createState() => _LocalMusicListScreenState();
}

class _LocalMusicListScreenState extends State<LocalMusicListScreen> {
  // Initialize the native audio query engine
  final OnAudioQuery _audioQuery = OnAudioQuery();

  @override
  void initState() {
    super.initState();
    _requestStoragePermission();
  }

  // Local storage reading permission routine
  void _requestStoragePermission() async {
    // Note: Use permission_handler or built-in check methods for production
    bool permissionStatus = await _audioQuery.checkAndRequest(
      retryRequest: true,
    );
    if (permissionStatus) {
      setState(() {}); // Refresh UI once permissions are granted
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Device Music Library')),
      body: FutureBuilder<List<SongModel>>(
        // 1. Fire off the system query to fetch local songs
        future: _audioQuery.querySongs(
          sortType: SongSortType.TITLE,
          orderType: OrderType.ASC_OR_SMALLER,
          uriType: UriType.EXTERNAL,
          ignoreCase: true,
        ),
        builder: (context, snapshot) {
          // Handle error states
          if (snapshot.hasError) {
            return Center(
              child: Text('Error finding tracks: ${snapshot.error}'),
            );
          }

          // Handle loading states
          if (snapshot.data == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // Handle empty state cases
          if (snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No offline audio files discovered."),
            );
          }

          // 2. Safely capture the typed List of SongModels
          List<SongModel> songsList = snapshot.data!;

          return ListView.builder(
            itemCount: songsList.length,
            itemBuilder: (context, index) {
              // Extract individual model data properties
              SongModel song = songsList[index];

              return ListTile(
                title: Text(
                  song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(song.artist ?? "Unknown Artist"),

                // 3. Render artwork helper provided alongside the model context
                leading: QueryArtworkWidget(
                  id: song.id,
                  type: ArtworkType.AUDIO,
                  nullArtworkWidget: const CircleAvatar(
                    child: Icon(Icons.music_note),
                  ),
                ),
                onTap: () {
                  // Pass song.data (file path string) over to your audio engine setup
                  debugPrint("Target selected source file path: ${song.data}");
                },
              );
            },
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Video Mobile',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MediaViewerPage(),
    );
  }
}

class MediaViewerPage extends StatefulWidget {
  @override
  _MediaViewerPageState createState() => _MediaViewerPageState();
}

class _MediaViewerPageState extends State<MediaViewerPage> {
  late VideoPlayerController _assetVideoController;
  late VideoPlayerController _networkVideoController;

  @override
  void initState() {
    super.initState();
    // Inisialisasi video dari asset
    _assetVideoController = VideoPlayerController.asset('assets/edit.mp4')
      ..initialize().then((_) {
        setState(() {});
      });
    // Inisialisasi video dari jaringan (gunakan URL video publik)
    _networkVideoController = VideoPlayerController.network(
      'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    )..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _assetVideoController.dispose();
    _networkVideoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Video Mobile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Gambar dari Asset',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Image.asset('assets/edit.jpeg',
                      height: 200, fit: BoxFit.cover),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Gambar dari Jaringan',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Image.network(
                    'https://picsum.photos/300/200', // contoh gambar acak
                    height: 200,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) =>
                        Text('Gagal memuat gambar'),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Video dari Asset',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  _assetVideoController.value.isInitialized
                      ? AspectRatio(
                          aspectRatio: _assetVideoController.value.aspectRatio,
                          child: VideoPlayer(_assetVideoController),
                        )
                      : CircularProgressIndicator(),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _assetVideoController.value.isPlaying
                            ? _assetVideoController.pause()
                            : _assetVideoController.play();
                      });
                    },
                    child: Text(_assetVideoController.value.isPlaying
                        ? 'Pause'
                        : 'Play'),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('Video dari Jaringan',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  _networkVideoController.value.isInitialized
                      ? AspectRatio(
                          aspectRatio:
                              _networkVideoController.value.aspectRatio,
                          child: VideoPlayer(_networkVideoController),
                        )
                      : CircularProgressIndicator(),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _networkVideoController.value.isPlaying
                            ? _networkVideoController.pause()
                            : _networkVideoController.play();
                      });
                    },
                    child: Text(_networkVideoController.value.isPlaying
                        ? 'Pause'
                        : 'Play'),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                  child: Column(
                    children: const [
                      Text(
                        "Nama: M. Editia Tawaqal",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "NIM: 5520123089",
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Kelas: C 23",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

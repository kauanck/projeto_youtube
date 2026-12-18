import 'package:material_ui/material_ui.dart';
import 'package:projeto_youtube/api.dart';
import 'package:projeto_youtube/model/video.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Inicio extends StatefulWidget {
  final String pesquisa;

  const Inicio({super.key, required this.pesquisa});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {

  void _reproduzirVideo(String videoId) {
  final controller = YoutubePlayerController.fromVideoId(
    videoId: videoId,
    autoPlay: true,
  );

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: Text("Reproduzindo vídeo"),
        ),
        body: YoutubePlayer(
          controller: controller,
        ),
      ),
    ),
  );
}

  late Future<List<Video>> _videosFuture;

@override
void initState() {
  super.initState();
  _videosFuture = _listarVideos(widget.pesquisa);
}

@override
void didUpdateWidget(covariant Inicio oldWidget) {
  super.didUpdateWidget(oldWidget);

  if (oldWidget.pesquisa != widget.pesquisa) {
    _videosFuture = _listarVideos(widget.pesquisa);
  }
}

  // ignore: strict_top_level_inference
  _listarVideos(String pesquisa) {

    Api api = Api();
    return api.pesquisar(pesquisa);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return FutureBuilder<List<Video>>(
      future: _videosFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting ||
            snapshot.connectionState == ConnectionState.active) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
             child: Text("${snapshot.error}"),
             );
          }

        if (snapshot.hasData && snapshot.data!.isNotEmpty) {

          return ListView.separated(
            itemCount: snapshot.data!.length,
            separatorBuilder: (context, index) => Divider(
              height: 2,
              color: Colors.grey,
            ),
            itemBuilder: (context, index) {

              List<Video> videos = snapshot.data!;
              Video video = videos[index];

              return GestureDetector(
                onTap: () {
                  _reproduzirVideo(video.id);
                  },
                  child: Column(
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(video.imagem),
                      )
                    ),
                  ),
                  ListTile(
                    title: Text(video.titulo),
                    subtitle: Text(video.canal),
                    )
                  ],
                ),
              );
            },
          );
        }

        return const Center(
          child: Text("Nenhum dado a ser exibido"),
        );

      },
    );
  }
  
}
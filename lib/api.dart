
import 'dart:convert';
import 'secrets.dart';
import 'package:http/http.dart' as http;
import 'package:projeto_youtube/model/video.dart';



// ignore: constant_identifier_names
const ID_CANAL = "UCVHFbqXqoYvEWM1Ddxl0QDg";
// ignore: constant_identifier_names
const URL_BASE = "https://youtube.googleapis.com/youtube/v3/";

class Api {

 


Future<List<Video>> pesquisar(String pesquisa) async {

  String playlistId = "UU${ID_CANAL.substring(2)}";

  http.Response response = await http.get(
    Uri.https(
      "youtube.googleapis.com",
      "/youtube/v3/playlistItems",
      {
        "part": "snippet,contentDetails",
        "playlistId": playlistId,
        "maxResults": "20",
        "key": CHAVE_YOUTUBE_API,
      },
    ),
  );

  if (response.statusCode == 200) {

    Map<String, dynamic> dadosJson = json.decode(response.body);

    List<Video> videos = dadosJson["items"].map<Video>(
      (map) {
        return Video.fromJson(map);
      }
    ).toList();

    // Se não houver pesquisa, retorna todos os vídeos.
    if (pesquisa.isEmpty) {
      return videos;
    }

    // Filtra os vídeos pelo título.
    List<Video> videosFiltrados = videos.where((video) {
      return video.titulo.toLowerCase().contains(
        pesquisa.toLowerCase()
      );
    }).toList();

    return videosFiltrados;

  } else {
    throw Exception(
      "Erro ao carregar vídeos: ${response.statusCode} - ${response.body}"
    );
  }
}

}
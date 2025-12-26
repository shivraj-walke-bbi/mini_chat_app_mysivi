import 'dart:math';
import 'package:dio/dio.dart';

class ChatRemoteDataSource {
  final Dio dio;
  final _rand = Random();

  ChatRemoteDataSource(this.dio);

  Future<String> fetchReceiverText() async {
    const url = 'https://dummyjson.com/comments?limit=10';
    try {
      final res = await dio.get(url);
      final data = res.data;
      final comments = (data['comments'] as List<dynamic>);
      if (comments.isEmpty) return "…";
      final pick = comments[_rand.nextInt(comments.length)];
      final body = (pick['body'] ?? '').toString().trim();
      return body.isEmpty ? "…" : body;
    } catch (_) {
      return "Sorry, I couldn't fetch a reply right now.";
    }
  }
}

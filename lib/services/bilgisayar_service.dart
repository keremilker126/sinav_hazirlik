import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bilgisayar.dart';

class BilgisayarService {
  final String baseUrl = 'http://localhost:5276/api/Bilgisayar';

  Future<List<Bilgisayar>> getAll() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Bilgisayar.fromJson(e)).toList();
    } else {
      throw Exception('Veri alınamadı');
    }
  }

  Future<Bilgisayar> create(Bilgisayar b) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(b.toJson()),
    );
    if (response.statusCode == 201) {
      return Bilgisayar.fromJson(json.decode(response.body));
    } else {
      throw Exception('Bilgisayar eklenemedi');
    }
  }

  Future<void> update(Bilgisayar b) async {
    final response = await http.put(
      Uri.parse('$baseUrl/${b.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(b.toJson()),
    );
    if (response.statusCode != 204) {
      throw Exception('Bilgisayar güncellenemedi');
    }
  }

  Future<void> delete(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 204) {
      throw Exception('Bilgisayar silinemedi');
    }
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'berita_model.dart' as model;

class ApiService {
  Future<List<model.Berita>> fetchBerita() async {
    final response = await http.get(
      Uri.parse('https://newsdata.io/api/1/latest?apikey=pub_0c77810852004fd188f85e4e5437b55c&q=indonesia'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((item) => model.Berita.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil data berita');
    }
  }
}

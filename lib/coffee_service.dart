import 'package:http/http.dart' as http;
import 'dart:convert';

class CoffeeService {
  static const String _url = 'https://coffee.alexflipnote.dev/random.json';

  static Future<String> obtenerCafe() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['file']; 
      } else {
        throw Exception('Error al servir el café');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
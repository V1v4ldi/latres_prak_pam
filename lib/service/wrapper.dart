import 'package:http/http.dart' as http;

final x = "";

final String allData = 'https://www.amiiboapi.com/api/amiibo';

class Wrapper {
  Future<http.Response> fetchAll() async {
    final url = Uri.parse(allData);
    return http.get(url);
  }
}

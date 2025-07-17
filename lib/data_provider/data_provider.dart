import 'package:http/http.dart' as http;

Future<http.Response> getManyData(String url) async {
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    return response;
  } else {
    throw Exception('Faild to get data from $url');
  }
}

Future<dynamic> getOneData() async {}

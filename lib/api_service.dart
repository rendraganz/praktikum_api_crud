import 'dart:convert'; //untuk fungsi jsonDecode
import 'package:http/http.dart' as http;
import 'user_model.dart';

class ApiService {
  final String baseUrl = "http://reqres.in/api";

  //read (get) untuk mengambil daftar user dari api
  Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse('$baseUrl/users?page=2'));

    if (response.statusCode == 200) {
      //jika servrer mngembalikan status 200 OK, parse json
      final Map<String, dynamic> data = jsonDecode(response.body);
      List<dynamic> userListJson = data['data'];

      // ubah setiap item json menjadi objek user
      return userListJson.map((json) => User.fromJson(json)).toList();
    } else {
      //jika respon bukan 200 OK, lempar Exception
      throw Exception('failed to load users: ${response.statusCode}');
    }
  }

  // create/ppost user
  Future<Map<String, dynamic>> createUser(String name, String job) async {
    final response = await http.post(
      Uri.parse('$base64Url/users'),
      headers: <String, String>{
        'content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{'name': name, 'job': job}),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to create user: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> updateUser(String id, String name, String job) async {
    if (id.isEmpty) throw Exception('ID tidak boleh kosong');
    final response = await http.put(
      Uri.parse('$baseUrl/users/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'name': name,
        'job': job,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to update user: ${response.statusCode}');
    }
  }

  Future<void> deleteUser(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/users/$id')
    );

    if (response.statusCode != 204) {
      throw Exception('Failed to delete user: ${response.statusCode}');
    }
  }
}

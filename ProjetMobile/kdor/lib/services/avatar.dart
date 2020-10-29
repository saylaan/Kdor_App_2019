import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'dart:convert';
//import 'dart:js';

class AvatarController {
  String data;
  var url = 'https://avatars.dicebear.com/api/male/jimmy.svg?option[mood][]=happy]';

  void getAvatar() async {
    //context.callMethod('alert', ['Hello from Dart!']); BUG

    //http.Response response =  await http.get('https://jsonplaceholder.typicode.com/posts/1');
    //http.Response response =  await http.get('https://avatargen.io/api/generator/male');
    http.Response response =  await http.get('https://avatars.dicebear.com/api/avataaars/example.svg?options[top][]=shortHair&options[accessoriesChance]=93');
    //Map data = jsonDecode(response.body);
    data = response.body.toString();
    print(data);
  }
}
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart' as svg;
import 'dart:convert';

class Loading extends StatefulWidget {
  @override
  _LoadingState createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {

  String data;
  var url = 'https://avatars.dicebear.com/api/male/jimmy.svg?option[mood][]=happy]';

  void getData() async {

    //http.Response response =  await http.get('https://jsonplaceholder.typicode.com/posts/1');
    http.Response response =  await http.get('https://avatargen.io/api/generator/male');
    //http.Response response =  await http.get('https://avatars.dicebear.com/api/avataaars/example.svg?options[top][]=shortHair&options[accessoriesChance]=93');
    //Map data = jsonDecode(response.body);
    data = response.body.toString();
    print(data);

    //url = 'https://avatars.dicebear.com/api/avataaars/example.svg?options[top][]=shortHair&options[accessoriesChance]=93';
  }

  @override
  void initState() {
    super.initState();
    getData();

    print('initState function ran');
  }

  @override
  Widget build(BuildContext context) {
    print('build function ran');
    return Scaffold(
      body: Column(
        children: <Widget>[
          Text(
              'Loading Screen'
          ),
          svg.SvgPicture.network(
            '$url',
            height: 60.0,
            width: 70.0,
          )
        ],
      )
    );
  }
}



import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
                icon: Icon(Icons.account_circle),
                label: Container(
                    width: 100,
                    child: Text('Connect'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/register');
                },
                icon: Icon(Icons.account_circle),
                label: Container(
                    width: 100,
                    child: Text('Sign in'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/avatar');
                },
                icon: Icon(Icons.face),
                label: Container(
                    width: 100,
                    child: Text('Avatar'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/user');
                },
                icon: Icon(Icons.assignment_ind),
                label: Container(
                    width: 100,
                    child: Text('User management'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/vote');
                },
                icon: Icon(Icons.assignment),
                label: Container(
                    width: 100,
                    child: Text('Vote interface'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/');
                },
                icon: Icon(Icons.autorenew),
                label: Container(
                    width: 100,
                    child: Text('Load data'))),
          ],
        ),
      ),
    );
  }
}

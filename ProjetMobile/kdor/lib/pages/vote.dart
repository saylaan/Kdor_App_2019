import 'package:flutter/material.dart';

class Vote extends StatefulWidget {
  @override
  _VoteState createState() => _VoteState();
}

class _VoteState extends State<Vote> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('Vote'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/vote/legislative');
                },
                icon: Icon(Icons.check),
                label: Container(
                    width: 200,
                    child: Text('Legislative referendum (suggest a law)'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/vote/repeal');
                },
                icon: Icon(Icons.cancel),
                label: Container(
                    width: 200,
                    child: Text('Repeal referendum (remove a law)'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/vote/constitutional');
                },
                icon: Icon(Icons.developer_mode),
                label: Container(
                    width: 200,
                    child: Text('Constitutional referendum (modify constitution)'))),
            FlatButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/vote/revocatory');
                },
                icon: Icon(Icons.block),
                label: Container(
                    width: 200,
                    child: Text('Revocatory referendum (recall an elected official)'))),
          ],
        ),
      ),
    );
  }
}

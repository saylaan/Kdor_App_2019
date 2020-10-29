import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Home(),
));

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Home page'),
        centerTitle: true,
        backgroundColor: Colors.indigo[600],
        elevation: 0.0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: IconButton(
                  onPressed: () {},
                    padding: EdgeInsets.all(3.0),
                  icon: Icon(
                    Icons.airport_shuttle,
                    color: Colors.lightBlue,
                    size: 50.0,
                  )
                ),
              ),
              Expanded(
                flex: 3,
                child: Container(
                  padding: EdgeInsets.all(20.0),
                  //margin: EdgeInsets.all(10.0),
                  color: Colors.indigo[600],
                  child: Center(child: Text('Welcome on K\'DOR !')),
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.all(20.0),
                  //margin: EdgeInsets.all(10.0),
                  color: Colors.amber[600],
                  child: Center(child: Text('TM')),
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: Container(
                  //padding: EdgeInsets.all(20.0),
                  margin: EdgeInsets.all(10.0),
                  //color: Colors.white,
                  child: Image.asset('assets/a-vote-shadow.jpg'),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  //padding: EdgeInsets.all(20.0),
                  margin: EdgeInsets.all(10.0),
                  //color: Colors.white,
                  child: Image.asset('assets/gilet_jaune_NB.jpg'),
                ),
              )
            ],
          ),
          Container(
            padding: EdgeInsets.all(20.0),
            margin: EdgeInsets.fromLTRB(0, 0, 0, 60.0),
            color: Colors.indigo[600],
            child: Text(
              'DESCRIPTION',
              style: TextStyle(
                letterSpacing: 2.0,
              ),
            ),
          ),
        ],
      )
      //Center(
        //child:
        //Image.asset('assets/a-vote-shadow.jpg')
        /*
          Icon(
            Icons.airport_shuttle,
            color: colors.lightBlue,
            size: 50.0,
            ),
          Image.network('url ')(
          //image: AssetImage('assets/a_vote_sticker.jpg'),
          //image: NetworkImage('https://images.unsplash.com/photo-1540910419892-4a36d2c3266c?ixlib=rb-1.2.1&auto=format&fit=crop&w=1050&q=80'),
        )*/,
        /*Text(
          'Hello bitches !',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26.0,
            fontFamily: 'Fondamento',
            letterSpacing: 2.0,
            color: Colors.grey[600],
          ),
        ),*/
      //),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('You clicked me!');
        },
        child: Text('Click'),
        backgroundColor: Colors.indigo[600],
      ),
    );
  }
}

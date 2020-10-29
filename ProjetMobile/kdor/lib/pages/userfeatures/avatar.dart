import 'package:flutter/material.dart';
import 'package:kdor/services/avatar.dart';
import 'package:kdor/widgets/avatarName.dart';
import 'package:kdor/widgets/avatarPicture.dart';
import 'package:kdor/widgets/avatarAge.dart';
import 'package:kdor/widgets/avatarGender.dart';
import 'package:kdor/widgets/avatarMood.dart';

class Avatar extends StatefulWidget {
  @override
  _AvatarState createState() => _AvatarState();
}

class _AvatarState extends State<Avatar> {

  int _selectedIndex = 0;
  static const TextStyle optionStyle =
  TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  /*static const List<Widget> _widgetOptions = <Widget>[
    Text(
      'Index 0: Avatar',
      style: optionStyle,
    ),
    Text(
      'Index 1: Face Recognition',
      style: optionStyle,
    ),
    Text(
      'Index 2: Customize',
      style: optionStyle,
    ),
  ];*/

  void _onItemTapped(int index) {
    List<String> routes = ['/avatar', '/recognition', '/avatarsettings', '/'];
    setState(() {
      _selectedIndex = index;
      Navigator.pushNamed(context, routes[index]);
    });
  }

  @override
  Widget build(BuildContext context) {
    AvatarController().getAvatar();
    return Scaffold(
      backgroundColor: Colors.indigo[600],
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('Avatar'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          FractionallySizedBox(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Colors.blueGrey, Colors.lightBlueAccent]),
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: ListView(
              shrinkWrap: true,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Row(children: <Widget>[
                      AvatarName('John').getWidget(),
                      AvatarPicture(
                          'https://avatars.dicebear.com/api/male/john.svg?mood[]=happy'
                      ).getWidget(),
                    ]),
                    SizedBox(height: 100),
                    Divider(indent: 40, endIndent: 40, thickness: 2, color: Colors.black,),
                    SizedBox(height: 30),
                    AvatarAge(30).getWidget(),
                    SizedBox(height: 30),
                    Divider(indent: 40, endIndent: 40, thickness: 2, color: Colors.black,),
                    SizedBox(height: 30),
                    AvatarGender('Male').getWidget(),
                    SizedBox(height: 30),
                    Divider(indent: 40, endIndent: 40, thickness: 2, color: Colors.black,),
                    SizedBox(height: 30),
                    AvatarMood('Happy').getWidget(),

/*
                    AvatarMood('Happy'),
*/
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            backgroundColor: Colors.blue,
            icon: Icon(Icons.person_pin),
            title: Text('Avatar'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_front),
            title: Text('Scan'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            title: Text('Customize'),
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
      ),
    );
  }
}

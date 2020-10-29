import 'package:flutter/material.dart';
import 'package:kdor/services/avatar.dart';
//import 'dart:developer';
import 'dart:io';
import 'package:camera_camera/camera_camera.dart';

class AvatarRecognition extends StatefulWidget {
  @override
  _AvatarRecognitionState createState() => _AvatarRecognitionState();
}

class _AvatarRecognitionState extends State<AvatarRecognition> {
  File val;

  int _selectedIndex = 1;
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
    List<String> routes = ['/avatar', '/recognition', '/avatarsettings'];
    setState(() {
      _selectedIndex = index;
      Navigator.pushNamed(context, routes[index]);
    });
  }

  @override
  Widget build(BuildContext context) {
    AvatarController().getAvatar();
    return Scaffold(
      //backgroundColor: Colors.indigo[600],
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('Face scan'),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
          child: Icon(Icons.camera_alt),
          onPressed: () async {
            val = await showDialog(
                context: context,
                builder: (context) => Camera(
                  mode: CameraMode.fullscreen,
                  initialCamera: CameraSide.front,
                  //enableCameraChange: false,
                  //  orientationEnablePhoto: CameraOrientation.landscape,
                  onChangeCamera: (direction, _) {
                    print('--------------');
                    print('$direction');
                    print('--------------');
                  },

                  // imageMask: CameraFocus.square(
                  //   color: Colors.black.withOpacity(0.5),
                  // ),
                ));
            setState(() {});
          }),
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
                height: MediaQuery.of(context).size.height * 0.7,
                width: MediaQuery.of(context).size.width * 0.8,
                child: val != null
                    ? Image.file(
                  val,
                  fit: BoxFit.contain,
                )
                    : Align(
                  alignment: Alignment.center,
                  child: Center(child: Text('Tire a foto')),
                ),
              ),
            )
          ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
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
          )
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
        //backgroundColor: Colors.blue,
      ),
    );
  }
}

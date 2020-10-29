import 'package:flutter/material.dart';

import 'package:kdor/widgets/buttonRegister.dart';
import 'package:kdor/widgets/newEmail.dart';
import 'package:kdor/widgets/newName.dart';
import 'package:kdor/widgets/password.dart';
import 'package:kdor/widgets/signup.dart';
import 'package:kdor/widgets/textNew.dart';
import 'package:kdor/widgets/userOld.dart';

class Register extends StatefulWidget {
  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[600],
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('K\'dor ~ Register'),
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
                    Row(
                      children: <Widget>[
                        SignUp(),
                        TextNew(),
                      ],
                    ),
                    SizedBox(height: 50),
                    NewName(),
                    NewEmail(),
                    PasswordInput(),
                    UserOld(),
                    ButtonNewUser(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
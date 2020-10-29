import 'package:flutter/material.dart';

import 'package:kdor/widgets/buttonLogin.dart';
import 'package:kdor/widgets/first.dart';
import 'package:kdor/widgets/forgot.dart';
import 'package:kdor/widgets/inputEmail.dart';
import 'package:kdor/widgets/password.dart';
import 'package:kdor/widgets/signin.dart';
import 'package:kdor/widgets/textLogin.dart';

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[600],
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('K\'dor ~ Login'),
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
                      SignIn(),
                      TextLogin(),
                    ]),
                    SizedBox(height: 40),
                    InputEmail(),
                    PasswordInput(),
                    FirstTime(),
                    Forgot(),
                    ButtonLogin(),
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
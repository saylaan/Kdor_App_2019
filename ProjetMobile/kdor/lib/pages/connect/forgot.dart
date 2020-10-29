import 'package:flutter/material.dart';

import 'package:kdor/widgets/textForgot.dart';
import 'package:kdor/widgets/forgotTitle.dart';
import 'package:kdor/widgets/forgotEmail.dart';
import 'package:kdor/widgets/forgotCancel.dart';
import 'package:kdor/widgets/buttonForgot.dart';

class Forgot extends StatefulWidget {
  @override
  _ForgotState createState() => _ForgotState();
}

class _ForgotState extends State<Forgot> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[600],
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('K\'dor ~ Forgot Password'),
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
                          ForgotTitle(),
                          TextForgot(),
                        ]),
                    SizedBox(height: 60,),
                    ForgotEmail(),
                    SizedBox(height: 60,),
                    Row(
                      children: <Widget>[
                        ForgotCancel(),
                        ButtonForgot(),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
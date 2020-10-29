import 'package:flutter/material.dart';

class TextForgot extends StatefulWidget {
  @override
  _TextForgotState createState() => _TextForgotState();
}

class _TextForgotState extends State<TextForgot> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0, left: 10.0),
      child: Container(
        //color: Colors.green,
        //height: 200,
        width: 200,
        child: Column(
          children: <Widget>[
            Container(
              height: 60,
            ),
            Center(
              child: Text(
                'Fill in the form and receive a recovery email !',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

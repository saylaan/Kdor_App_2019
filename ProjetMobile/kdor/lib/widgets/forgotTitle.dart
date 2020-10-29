import 'package:flutter/material.dart';

class ForgotTitle extends StatefulWidget {
  @override
  _ForgotTitleState createState() => _ForgotTitleState();
}

class _ForgotTitleState extends State<ForgotTitle> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 0.0, left: 10),
      child: RotatedBox(
          quarterTurns: -1,
          child: Text(
            'Reset',
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w900,
            ),
          )),
    );
  }
}

import 'package:flutter/material.dart';

class AvatarName {
  String name;

  AvatarName(this.name);

  Widget getWidget() {
    return Padding(
      padding: const EdgeInsets.only(top: 0.0, left: 30),
      child: RotatedBox(
          quarterTurns: -1,
          child: Text(
            '${this.name}',
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w900,
            ),
          )),
    );
  }
}
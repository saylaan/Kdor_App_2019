import 'package:flutter/material.dart';

class AvatarGender {
  String gender;

  AvatarGender(this.gender);

  Widget getWidget() {
    return Padding(
        padding: const EdgeInsets.only(top: 0.0, left: 0.0),
        child: Column(
          children: <Widget>[
            //Divider(indent: 40, endIndent: 40, thickness: 2, color: Colors.black,),
            Row(
              children: <Widget>[
                Expanded(flex: 2, child: Center(child: Text('Gender'))),
                //VerticalDivider(indent: 0, endIndent: 0, color: Colors.black, thickness: 100,),
                SizedBox(width: 10,
                  child: Center(
                    child: Container(
                      width: 2,
                      margin: EdgeInsetsDirectional.only(start: 0, end: 0),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.black, width: 30),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(flex: 3, child: Center(child: Text('${this.gender}')))
              ],
            ),
          ],
        )
    );
  }
}
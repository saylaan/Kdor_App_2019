import 'package:flutter/material.dart';

class ForgotCancel extends StatefulWidget {
  @override
  _ForgotCancelState createState() => _ForgotCancelState();
}

class _ForgotCancelState extends State<ForgotCancel> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 125, right: 50, left: 45),
      child: Container(
        alignment: Alignment.bottomLeft,
        //height: 50,
        width: MediaQuery.of(context).size.width/3,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.blue[300],
              blurRadius: 10.0, // has the effect of softening the shadow
              spreadRadius: 1.0, // has the effect of extending the shadow
              offset: Offset(
                5.0, // horizontal, move right 10
                5.0, // vertical, move down 10
              ),
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: FlatButton(
          onPressed: () {
            print('Cancel password reset.');
            Navigator.pushNamed(context, '/login');
          },
          child: Center(
            child: Icon(
              Icons.cancel,
              color: Colors.lightBlueAccent,
              size: 40,
            ),
          )
        ),
      ),
    );
  }
}

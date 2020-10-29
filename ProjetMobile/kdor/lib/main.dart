import 'package:flutter/material.dart';
import 'package:kdor/pages/loading.dart';
import 'package:kdor/pages/connect/login.dart';
import 'package:kdor/pages/connect/register.dart';
import 'package:kdor/pages/home.dart';
import 'package:kdor/pages/userfeatures/avatar.dart';
import 'package:kdor/pages/userfeatures/avatarRecognition.dart';
import 'package:kdor/pages/userfeatures/avatarSettings.dart';
import 'package:kdor/pages/userfeatures/user.dart';
import 'package:kdor/pages/vote.dart';
import 'package:kdor/pages/connect/forgot.dart';
import 'package:kdor/pages/referendum/constitutional.dart';
import 'package:kdor/pages/referendum/legislative.dart';
import 'package:kdor/pages/referendum/repeal.dart';
import 'package:kdor/pages/referendum/revocatory.dart';

void main() => runApp(MaterialApp(
  title: 'K\'dor App',
  theme: ThemeData(
    primaryColor: Colors.indigo[600],
  ),
  initialRoute: '/home',
  routes: {
    //'/' : (context) => Loading(),
    '/' : (context) => Home(),
    '/home' : (context) => Home(),
    '/login' : (context) => Login(),
    '/register' : (context) => Register(),
    '/forgot' : (context) => Forgot(),
    '/user' : (context) => User(),
    '/avatar' : (context) => Avatar(),
    '/vote' : (context) => Vote(),
    '/vote/constitutional' : (context) => ConstitutionalReferendum(),
    '/vote/legislative' : (context) => LegislativeReferendum(),
    '/vote/repeal' : (context) => RepealReferendum(),
    '/vote/revocatory' : (context) => RevocatoryReferendum(),
    '/recognition' : (context) => AvatarRecognition(),
    '/avatarsettings' : (context) => AvatarSettings(),
  },
));
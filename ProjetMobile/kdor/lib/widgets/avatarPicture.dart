import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart' as svg;
//import 'package:avataaar_image/avataaar_image.dart';

class AvatarPicture {
  String url;

  AvatarPicture(this.url);

  Widget getWidget() {
    return Expanded(
      flex: 1,
      child:
      svg.SvgPicture.network(
        '${this.url}',
        height: 200.0,
        width: 200.0,
      ),
    );
  }
}
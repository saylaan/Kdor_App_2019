import 'package:flutter/material.dart';
import 'package:kdor/widgets/constitutionalItem.dart';
import 'package:kdor/services/referendum.dart';

class ConstitutionalReferendum extends StatefulWidget {
  @override
  _ConstitutionalReferendumState createState() => _ConstitutionalReferendumState();
}

class _ConstitutionalReferendumState extends State<ConstitutionalReferendum> {

  List<String> label;
  List<String> description;
  List<int> colorCodes = <int>[600, 500, 100, 600, 500, 100, 600, 500, 100];

  @override
  void initState() {
    super.initState();
    label = ReferendumController().getConstLabel();
    description = ReferendumController().getConstDescription();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.indigo[900],
        title: Text('Constitutional Referendum'),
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
            child: ListView.separated(
              padding: const EdgeInsets.all(10),
              itemCount: label.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(20),
                  //height: 70,
                  //color: Colors.amber[colorCodes[index]],
                  child: Column(
                    children: <Widget>[
                      Container(
                        color: Colors.blue[colorCodes[index]],
                        child: Column(
                          children: <Widget>[
                            Center(child: Text('Label ${label[index]}')),
                            Center(child: Text('Description ${description[index]}')),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) => const Divider(),
            ),
          ),
        ],
      ),
    );
  }
}

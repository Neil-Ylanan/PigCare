import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        alignment: Alignment.center,
        color: Colors.blue,
        margin: EdgeInsets.all(40.0),
        child: Column(
          children: <Widget>[
            Text(
              "Fight",
              textDirection: TextDirection.ltr,
              style: TextStyle(decoration: TextDecoration.none, fontSize: 75.0),
            ),

            SizeBox(height: 10.0),

            Text(
              "Airplane",
              textDirection: TextDirection.ltr,
              style: TextStyle(decoration: TextDecoration.none, fontSize: 20.0),
            ),

            Row(
              children: <Widget>[
                Text(
                  "Fight",
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    fontSize: 75.0,
                  ),
                ),

                Text(
                  "Airplane",
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    fontSize: 20.0,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

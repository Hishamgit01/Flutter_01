import 'package:flutter/material.dart';

class Authentication extends StatefulWidget {
  const Authentication({super.key});

  @override
  State<Authentication> createState() => _AuthenticationState();
}

class _AuthenticationState extends State<Authentication> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment(0.8, 1),
          colors: <Color>[
            Color(0xff1f005c),
            Color(0xff5b0060),
            Color(0xff870160),
            Color(0xffac255e),
            Color(0xffca485c),
            Color(0xffe16b5c),
            Color(0xfff39060),
            Color(0xffffb56b),
          ], // Gradient from https://learnui.design/tools/gradient-generator.html
          tileMode: TileMode.mirror,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.only(left: 315, top: 40),
              width: 81,
              height: 30,
              decoration: BoxDecoration(
                color: Color(0xff000000),
                borderRadius: BorderRadius.all(Radius.circular(22)),
              ),
              child: Center(
                child: Text(
                  "Skip",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 400, left: 10),
              child: SizedBox(
                width: 300,
                child: TextField(
                  decoration: InputDecoration(
                    filled: true,
                    focusColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Enter a search term',
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 5, top: 40),
              width: 300,
              height: 50,
              color: Colors.black,
              child: Center(
                child: Text("Send Otp", style: TextStyle(color: Colors.white)),
              ),
            ),
            SizedBox(height: 40),
            Row(
              children: <Widget>[
                Expanded(child: Divider(color: Colors.green)),
                Text("OR", style: TextStyle(color: Colors.white)),
                Expanded(child: Divider(color: Colors.green)),
              ],
            ),
            Container(
              margin: EdgeInsets.only(left: 20, top: 50),
              width: 300,
              height: 50,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.email),
                  Text(
                    "continue with email",
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 20, top: 15),
                  width: 180,
                  height: 50,
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(Icons.facebook),
                      Text("Facebook", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 20, top: 15),
                  width: 180,
                  height: 50,
                  color: Colors.white,
                  child: Center(
                    child: Text(
                      "Google",
                      style: TextStyle(color: Colors.black),
                    ),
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

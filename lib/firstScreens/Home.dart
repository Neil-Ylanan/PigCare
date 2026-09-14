import 'package:flutter/material.dart';

class LogInScreen extends StatefulWidget {
  @override
  State<LogInScreen> createState() => LogInScreenState();
}

class LogInScreenState extends State<LogInScreen> {
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext LogIn) {
    return Scaffold(
      backgroundColor: Color(0xFFD8FFE4),
      appBar: AppBar(
        title: Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text("Log In"),
        ),
        toolbarHeight: 30,
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.only(top: 70, left: 40, right: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              'images/piglogo.png',
              width: 200,
              height: 215,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 15),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Care for Pigs Far Away",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                  fontSize: 20,
                ),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xFFFAFAFA),
                hintText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            TextField(
              obscureText: isPasswordHidden,
              decoration: InputDecoration(
                filled: true,
                fillColor: Color(0xFFFAFAFA),
                hintText: "Password",
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordHidden ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },
                ),
              ),
            ),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "Forgot Password?",
                style: TextStyle(
                  color: Color(0xFF1B5E20),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            LogInButton(),
            SizedBox(height: 10),

            Row(
              children: [
                Expanded(child: Divider(color: Colors.blueGrey, thickness: 2)),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    "or Continue with",
                    style: TextStyle(
                      color: Colors.blueGrey,
                      fontWeight: FontWeight(600),
                      fontSize: 15,
                    ),
                  ),
                ),

                Expanded(child: Divider(color: Colors.blueGrey, thickness: 2)),
              ],
            ),
            GoogleButton(),
          ],
        ),
      ),
    );
  }
}

class LogInButton extends StatelessWidget {
  @override
  Widget build(BuildContext LogInButtoncontext) {
    return Container(
      margin: EdgeInsets.only(top: 40),
      height: 50,
      width: 200,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF2D7A4B),
          foregroundColor: Colors.white,
          elevation: 10.0,
        ),
        onPressed: () => LogIn(LogInButtoncontext),
        child: Text(
          "Log In",
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
        ),
      ),
    );
  }

  void LogIn(BuildContext LogInButtonContext) {
    var alertDialog = AlertDialog(
      title: Text("Log In Status"),
      content: Text("Log In Successfully"),
    );

    showDialog(
      context: LogInButtonContext,
      builder: (BuildContext LogInButtonContext) {
        return alertDialog;
      },
    );
  }
}

class GoogleButton extends StatelessWidget {
  @override
  Widget build(BuildContext GoogleButtoncontex) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.only(top: 20),
            height: 50,
            width: 155,

            child: ElevatedButton(
              onPressed: () {
                print("Google Log In Clicked!");
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("images/googlelogo.jpg", width: 20, height: 40),

                  Text(
                    "Google",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight(900),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),

            SizedBox(width: 20,),
          Container(
            margin: EdgeInsets.only(top: 20),
            height: 50,
            width: 155,

            child: ElevatedButton(
              onPressed: () {
                print("Facebook Log In Clicked!");
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("images/facebooklogo.png", height: 20, width: 40),

                  Text(
                    "Facebook",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight(900),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
